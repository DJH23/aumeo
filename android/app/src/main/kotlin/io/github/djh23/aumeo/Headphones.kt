package io.github.djh23.aumeo

import kotlin.math.abs
import kotlin.math.ln
import kotlin.math.min
import kotlin.math.pow
import kotlin.math.roundToInt

/**
 * What the hearing test needs to know about the headphones, in the order of [Eq.BANDS].
 *
 * [expected] is how much louder than the maker's correction a tone must be for normal hearing.
 * [tuning] corrects the headphones' own sound, in dB.
 */
data class Headphones(
    val id: String,
    val label: String,
    val hardToDrive: Boolean,
    val expected: List<Int>,
    val tuning: List<Float>,
) {
    val builtIn get() = !id.startsWith(MINE)

    /** The loudest test tone for [band]. */
    fun maxLevel(band: Int): Int =
        if (hardToDrive) min(80, Protocol.loudestLevel(band) / 5 * 5) else 60

    companion object {
        val OTHER = Headphones("OTHER", "Not listed", false, List(8) { 0 }, List(8) { 0f })

        /**
         * Estimated from the oratory1990 and Rtings measurements in AutoEq, and normal hearing
         * thresholds. Measurements disagree at 12 kHz, so that tone is left as it is.
         */
        val DT_990_PRO = Headphones(
            "DT_990_PRO", "Beyerdynamic DT 990 Pro (250 ohm)", true,
            listOf(10, 10, 2, 0, 0, 9, 5, 0), listOf(0f, 0f, 1f, 0f, 1.5f, 2f, -3.5f, -3f),
        )
        /** How the ids of headphones the user added start. */
        const val MINE = "my-"

        /**
         * What a tone needs with headphones that already sound neutral: [DT_990_PRO]'s expected
         * levels minus AutoEq's correction for them (oratory1990). 12 kHz is not used.
         */
        private val NEUTRAL = listOf(12.7f, 12f, 0.8f, 0f, -0.1f, 10.5f, 10.1f)

        /** How far to trust measurements in each band. They vary a lot in the high treble. */
        private val TRUST = listOf(1f, 1f, 1f, 1f, 1f, 1f, 0.7f, 0.4f)

        /**
         * Reads AutoEq's "EqualizerAPO GraphicEq" file: `GraphicEQ: 20 -0.2; 21 -0.2; ...`.
         * Throws [IllegalArgumentException] if [text] is something else.
         */
        fun fromGraphicEq(id: String, label: String, text: String): Headphones {
            val line = text.lineSequence().map { it.trim().trimStart('\uFEFF') }
                .find { it.startsWith("GraphicEQ:", ignoreCase = true) }
            requireNotNull(line) { "No GraphicEQ line" }
            val points = line.substringAfter(':').split(';').filter { it.isNotBlank() }.map { pair ->
                val numbers = pair.trim().split(Regex("\\s+")).map { it.toDoubleOrNull() }
                val hz = numbers.getOrNull(0)
                val db = numbers.getOrNull(1)
                require(numbers.size == 2 && hz != null && db != null && hz > 0 && abs(db) <= 40) { "Bad point: $pair" }
                ln(hz) to db
            }
            require(points.zipWithNext().all { (a, b) -> a.first < b.first }) { "Not in order" }
            require(points.size >= 8 && points.first().first <= ln(125.0) && points.last().first >= ln(12000.0)) {
                "Not enough points"
            }
            fun at(x: Double): Double {
                val i = points.indexOfFirst { it.first >= x }
                if (i == -1) return points.last().second
                if (i == 0) return points.first().second
                val (x0, y0) = points[i - 1]
                val (x1, y1) = points[i]
                return y0 + (y1 - y0) * (x - x0) / (x1 - x0)
            }
            // Averaged over a third of an octave, and compared with 1 kHz.
            // tools/make_headphones.py does the same.
            val levels = Eq.BANDS.map { hz -> (-3..3).map { at(ln(hz * 2.0.pow(it / 18.0))) }.average() }
            return fromCorrection(
                id, label, false, levels.map { (it - levels[Eq.BANDS.indexOf(1000)]).toFloat() },
            )
        }

        /** [correction] is AutoEq's gain in each band, compared with 1 kHz. */
        fun fromCorrection(id: String, label: String, hardToDrive: Boolean, correction: List<Float>): Headphones {
            require(correction.size == Eq.BANDS.size)
            return Headphones(
                id, label, hardToDrive,
                expected = NEUTRAL.zip(correction) { a, b -> (a + b).roundToInt().coerceIn(-20, 25) } + 0,
                tuning = correction.zip(TRUST) { a, trust -> (a * trust * 2).roundToInt() / 2f },
            )
        }

        // Last, because it uses the values above.
        val BUILT_IN: List<Headphones> =
            listOf(OTHER) + (PopularHeadphones.ALL + DT_990_PRO).sortedBy { it.label.lowercase() }
    }
}
