package io.github.djh23.aumeo

import java.util.concurrent.LinkedBlockingQueue
import java.util.concurrent.TimeUnit
import kotlin.math.exp
import kotlin.math.min
import kotlin.math.pow
import kotlin.math.roundToInt
import kotlin.math.sqrt

/** Levels are in dB above the quietest tone, in the order of [Eq.BANDS]. Null means not heard. */
data class HearingResult(
    val left: List<Int?>,
    val right: List<Int?>,
    val reliable: Boolean,
    val headphones: Headphones = Headphones.OTHER,
)

/** What the test needs from the device. */
interface Tones {
    /** Mutes music and gets ready to play tones. */
    fun begin()
    fun play(right: Boolean, band: Int, level: Int)
    fun stop()
    /** Goes back to playing music. */
    fun end()
}

/** The person's button. */
class Listener {
    class Cancelled : Exception()

    private val presses = LinkedBlockingQueue<Unit>()
    @Volatile private var cancelled = false

    fun press() { presses.put(Unit) }

    fun cancel() {
        cancelled = true
        presses.put(Unit)
    }

    /** Waits up to [ms] for a press. */
    fun waitForPress(ms: Long): Boolean {
        val pressed = presses.poll(ms, TimeUnit.MILLISECONDS) != null
        if (cancelled) throw Cancelled()
        return pressed
    }
}

/**
 * Finds the quietest level someone hears. It keeps a probability for every possible threshold,
 * plays each tone at the most likely one, and stops once it is sure enough.
 *
 * In simulations this took under half the time of "down 10, up 5", with the same accuracy.
 * [near] is a guess from another tone or ear, and [max] the loudest level allowed.
 */
class Threshold(near: Int?, private val max: Int) {
    private val candidates = (-5..max + 10).toList()
    private var weights = candidates.map { if (near == null) 1.0 else exp(-((it - near) / 15.0).pow(2) / 2) + 0.05 }
    private var count = 0
    private var everHeard = false
    private var missesAtMax = 0

    var level = if (near == null) START else step(near - 5.0).coerceAtMost(LOUDEST_START)
        private set
    var done = false
        private set

    /** The answer once [done]. Null means that even the loudest tone was not heard. */
    var result: Int? = null
        private set

    fun answer(heard: Boolean) {
        check(!done)
        count++
        everHeard = everHeard || heard
        if (!heard && level == max) missesAtMax++
        weights = candidates.zip(weights) { threshold, weight ->
            // People sometimes miss a clear tone or press by mistake, hence 3% and 97%.
            val chance = 0.03 + 0.94 / (1 + exp((threshold - level) / 2.5))
            weight * if (heard) chance else 1 - chance
        }
        val total = weights.sum()
        val mean = candidates.zip(weights) { t, w -> t * w }.sum() / total
        val spread = sqrt(candidates.zip(weights) { t, w -> (t - mean).pow(2) * w }.sum() / total)
        done = missesAtMax == 2 || count == MOST_TONES || (everHeard && spread < 4)
        if (done) result = if (missesAtMax == 2 || !everHeard) null else mean.roundToInt().coerceIn(0, max)
        // Never jump up by more than 10.
        level = min(step(mean), level + 10)
    }

    private fun step(level: Double) = ((level / 5).roundToInt() * 5).coerceIn(0, max)

    companion object {
        const val START = 10
        const val LOUDEST_START = 40
        const val MOST_TONES = 9
    }
}

object HearingTest {
    /** 1 kHz first because it is the easiest to recognise. */
    private val ORDER = listOf(1000, 2000, 4000, 8000, 12000, 500, 250, 125).map(Eq.BANDS::indexOf)
    private const val TONE_MS = 1000L
    private const val LATE_MS = 500L

    /**
     * Runs the whole test, and always leaves the device playing music again if it still answers.
     * [onProgress] gets the ear and how much is done, from 0 to 1.
     */
    fun run(
        tones: Tones,
        headphones: Headphones,
        waitForPress: (Long) -> Boolean,
        gapMs: () -> Long = { (800L..1800L).random() },
        onProgress: (right: Boolean, done: Float) -> Unit,
    ): HearingResult {
        var played = 0
        var falsePresses = 0
        var finished = false

        fun heard(right: Boolean, band: Int, level: Int): Boolean {
            // Pressing in the silence means guessing. Wait for a quiet moment, but not for ever.
            var tries = 0
            while (waitForPress(gapMs()) && ++tries < 5) falsePresses++
            played++
            tones.play(right, band, level)
            val during = waitForPress(TONE_MS)
            tones.stop()
            return during || waitForPress(LATE_MS)
        }

        try {
            tones.begin()
            val ears = mutableListOf<List<Int?>>()
            for (right in listOf(false, true)) {
                val levels = arrayOfNulls<Int>(Eq.BANDS.size)
                ORDER.forEachIndexed { i, band ->
                    onProgress(right, ((if (right) ORDER.size else 0) + i) / (2f * ORDER.size))
                    // Start near a level already known: the other ear's, or a nearby tone's.
                    val near = when {
                        right -> ears[0][band] ?: headphones.maxLevel(band)
                        i == 0 -> null
                        else -> {
                            val known = if (Eq.BANDS[band] == 500) ORDER[0] else ORDER[i - 1]
                            levels[known] ?: headphones.maxLevel(known)
                        }
                    }
                    val threshold = Threshold(near, headphones.maxLevel(band))
                    while (!threshold.done) threshold.answer(heard(right, band, threshold.level))
                    levels[band] = threshold.result
                }
                ears += levels.toList()
            }
            finished = true
            tones.stop()
            tones.end()
            return HearingResult(ears[0], ears[1], falsePresses * 5 <= played, headphones)
        } catch (e: Listener.Cancelled) {
            finished = true
            // Not hidden if it fails, because music would stay muted.
            tones.stop()
            tones.end()
            throw e
        } finally {
            if (!finished) {
                runCatching { tones.stop() }
                runCatching { tones.end() }
            }
        }
    }

    /**
     * EQ gains for each ear. Like AumeoHub, this boosts by half the difference from the best
     * level in either ear. It then corrects the headphones' own sound.
     */
    fun gains(result: HearingResult): Pair<List<Float>, List<Float>> {
        val phones = result.headphones
        fun losses(levels: List<Int?>) =
            levels.mapIndexed { i, level -> (level ?: phones.maxLevel(i)) - phones.expected[i] }
        val left = losses(result.left)
        val right = losses(result.right)
        val best = (left + right).min()
        fun ear(losses: List<Int>) =
            Eq.gainsFor(losses.zip(phones.tuning) { loss, tuning -> (loss - best) / 2f + tuning })
        return ear(left) to ear(right)
    }
}
