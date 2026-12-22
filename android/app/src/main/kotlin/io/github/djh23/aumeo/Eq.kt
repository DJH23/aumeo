package io.github.djh23.aumeo

import kotlin.math.PI
import kotlin.math.abs
import kotlin.math.cos
import kotlin.math.log10
import kotlin.math.pow
import kotlin.math.roundToInt
import kotlin.math.sin

/** The EQ the user edits: one gain per band and ear, in dB. */
object Eq {
    /** The bands AumeoHub uses. */
    val BANDS = listOf(125, 250, 500, 1000, 2000, 4000, 8000, 12000)

    /** With the two bands that can only be set by hand, because the device has no test tones for them. */
    val ALL_BANDS = listOf(50) + BANDS + 16000
    const val MIN_DB = -12f

    /** No frequency may be boosted by more than this, even where bands add up. */
    const val MAX_DB = 12f
    const val MAX_BALANCE_DB = 10f

    /** The rate of Bluetooth music. By cable it is 48 kHz, which changes these sums very little. */
    private const val SAMPLE_RATE = 44100.0

    /** The device always works out its filters for this rate. */
    private const val DEVICE_RATE = 48000.0
    private val CHECKED_HZ = List(200) { 20.0 * 1000.0.pow(it / 199.0) }

    /** The bands to send, for [BANDS] or [ALL_BANDS]. Boosts are scaled down together if they add up to more than [MAX_DB]. */
    fun bands(gains: List<Float>): List<Band> {
        val hz = if (gains.size == ALL_BANDS.size) ALL_BANDS else BANDS
        require(gains.size == hz.size && gains.all { it.isFinite() })
        val wanted = gains.map { it.coerceIn(MIN_DB, MAX_DB) }
        var scale = 1f
        while (true) {
            val bands = hz.zip(wanted) { at, gain -> Band(at, if (gain > 0) gain * scale else gain) }
            if (peakDb(bands) <= MAX_DB) return bands
            scale -= 0.02f
        }
    }

    /**
     * How many dB each ear is turned down as a whole. [balance] makes one ear quieter, never the
     * other one louder. [avoidDistortion] then lowers both equally until nothing is boosted.
     */
    fun turnedDown(
        left: List<Float>, right: List<Float>, avoidDistortion: Boolean, balance: Float,
    ): Pair<Double, Double> {
        require(balance.isFinite())
        val limited = balance.coerceIn(-MAX_BALANCE_DB, MAX_BALANCE_DB).toDouble()
        val l = limited.coerceAtLeast(0.0)
        val r = (-limited).coerceAtLeast(0.0)
        val both = if (avoidDistortion) maxOf(peakDb(bands(left)) - l, peakDb(bands(right)) - r, 0.0) else 0.0
        return l + both to r + both
    }

    /** The filters to send for each ear. */
    fun filters(
        left: List<Float>, right: List<Float>, avoidDistortion: Boolean, balance: Float = 0f,
    ): Pair<List<Band>, List<Band>> {
        val (l, r) = turnedDown(left, right, avoidDistortion, balance)
        fun ear(gains: List<Float>, by: Double) = bands(gains).let { if (by < 0.1) it else lowered(it, by) }
        return ear(left, l) to ear(right, r)
    }

    /**
     * The same filters, with the frequencies to send so that they land in the right place over
     * Bluetooth. Without this they land 8% low. By cable, send them unchanged.
     */
    fun forBluetooth(bands: List<Band>): List<Band> =
        bands.map { it.copy(hz = (it.hz * DEVICE_RATE / SAMPLE_RATE).roundToInt()) }

    /** All 15 filters, spread out so that together they can also turn everything down evenly. */
    private val SPREAD_HZ = listOf(25, 50, 80, 125, 250, 500, 1000, 1400, 2000, 2800, 4000, 8000, 12000, 16500, 20000)

    /** Filters with the same shape as [bands], but [by] dB lower at every frequency. */
    private fun lowered(bands: List<Band>, by: Double): List<Band> {
        val points = CHECKED_HZ.filter { it <= 18000 }
        val target = points.map { responseDb(bands, it) - by }
        // The effect of each filter is almost proportional to its gain, so correct the rest in steps.
        val effect = SPREAD_HZ.map { hz -> points.map { peakingDb(Band(hz, -6f), it) / -6 } }
        val n = SPREAD_HZ.size
        var gains = List(n) { -by / 2 }
        repeat(25) {
            val now = SPREAD_HZ.zip(gains) { hz, gain -> Band(hz, gain.toFloat()) }
            val missing = points.mapIndexed { p, hz -> target[p] - responseDb(now, hz) }
            val matrix = Array(n) { i ->
                DoubleArray(n + 1) { j ->
                    if (j == n) points.indices.sumOf { effect[i][it] * missing[it] } - 0.3 * gains[i]
                    else points.indices.sumOf { effect[i][it] * effect[j][it] } + if (i == j) 0.3 else 0.0
                }
            }
            val change = solve(matrix)
            gains = gains.mapIndexed { i, gain -> (gain + 0.6 * change[i]).coerceIn(-24.0, 12.0) }
        }
        return SPREAD_HZ.zip(gains) { hz, gain -> Band(hz, gain.toFloat()) }
    }

    /** Solves linear equations. Each row ends with its right-hand side. */
    private fun solve(rows: Array<DoubleArray>): List<Double> {
        val n = rows.size
        for (i in 0 until n) {
            val best = (i until n).maxBy { abs(rows[it][i]) }
            rows[i] = rows[best].also { rows[best] = rows[i] }
            for (k in 0 until n) if (k != i) {
                val factor = rows[k][i] / rows[i][i]
                for (j in i..n) rows[k][j] -= factor * rows[i][j]
            }
        }
        return List(n) { rows[it][n] / rows[it][it] }
    }

    /** Gains that together come close to [target] at each band, because neighbours add up. */
    fun gainsFor(target: List<Float>): List<Float> {
        val wanted = target.map { it.coerceIn(MIN_DB, MAX_DB) }
        var gains = wanted
        repeat(30) {
            val bands = BANDS.zip(gains) { hz, gain -> Band(hz, gain) }
            gains = BANDS.indices.map { i ->
                (gains[i] + 0.5f * (wanted[i] - responseDb(bands, BANDS[i].toDouble()).toFloat())).coerceIn(MIN_DB, MAX_DB)
            }
        }
        return gains.map { (it * 2).roundToInt() / 2f }
    }

    /** The largest boost at any frequency, or 0 if nothing is boosted. */
    fun peakDb(bands: List<Band>): Double = CHECKED_HZ.maxOf { responseDb(bands, it) }.coerceAtLeast(0.0)

    fun responseDb(bands: List<Band>, hz: Double): Double = bands.sumOf { peakingDb(it, hz) }

    /** The gain at [hz] of a standard peaking filter (RBJ cookbook). */
    private fun peakingDb(band: Band, hz: Double): Double {
        val a = 10.0.pow(band.gainDb / 40.0)
        val w0 = 2 * PI * band.hz / SAMPLE_RATE
        val alpha = sin(w0) / (2 * band.width.q)
        val w = 2 * PI * hz / SAMPLE_RATE
        fun power(c0: Double, c1: Double, c2: Double): Double {
            val re = c0 + c1 * cos(w) + c2 * cos(2 * w)
            val im = c1 * sin(w) + c2 * sin(2 * w)
            return re * re + im * im
        }
        val middle = -2 * cos(w0)
        return 10 * log10(
            power(1 + alpha * a, middle, 1 - alpha * a) / power(1 + alpha / a, middle, 1 - alpha / a)
        )
    }
}
