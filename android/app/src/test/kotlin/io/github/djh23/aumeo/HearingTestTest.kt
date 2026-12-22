package io.github.djh23.aumeo

import kotlin.random.Random
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertThrows
import org.junit.Assert.assertTrue
import org.junit.Test

class HearingTestTest {
    /** A pretend person and device. [hears] decides whether a tone is heard. */
    private class Person(val guesses: Boolean = false, val hears: (Boolean, Int, Int) -> Boolean) : Tones {
        val log = mutableListOf<String>()
        val levels = mutableListOf<Int>()
        private var heard = false
        private val random = Random(1)
        override fun begin() { log += "begin" }
        override fun play(right: Boolean, band: Int, level: Int) {
            log += "play"
            levels += level
            heard = hears(right, band, level)
        }
        override fun stop() { log += "stop" }
        override fun end() { log += "end" }
        fun press(ms: Long): Boolean = if (ms == GAP) guesses && random.nextBoolean() else heard.also { heard = false }
        fun test() = HearingTest.run(this, Headphones.OTHER, ::press, { GAP }) { _, _ -> }
    }

    @Test fun findsEveryThreshold() {
        val left = listOf(5, 10, 15, 0, 20, 35, 40, 55)
        val right = left.reversed()
        val person = Person { r, band, level -> level >= (if (r) right else left)[band] }
        val result = person.test()
        (result.left + result.right).zip(left + right) { found, real -> assertEquals(real.toDouble(), found!!.toDouble(), 5.0) }
        assertTrue(result.reliable)
        assertTrue("${person.levels.size} tones", person.levels.size <= 100)
        assertEquals(listOf("begin", "play", "stop"), person.log.take(3))
        assertEquals(listOf("stop", "end"), person.log.takeLast(2))
    }

    @Test fun startsQuietAndNeverJumpsUp() {
        for (max in listOf(60, 80)) for (near in listOf(null, 0, 30, max)) for (real in 0..90 step 5) {
            val threshold = Threshold(near, max)
            assertTrue(threshold.level <= if (near == null) Threshold.START else Threshold.LOUDEST_START)
            while (!threshold.done) {
                val before = threshold.level
                threshold.answer(before >= real)
                assertTrue("$before to ${threshold.level}", threshold.level - before <= 10)
                assertTrue(threshold.level <= max)
            }
        }
    }

    @Test fun neverHeardIsNull() {
        val result = Person { r, _, _ -> !r }.test()
        assertTrue(result.right.all { it == null })
        assertTrue(result.left.all { it!! <= 5 })
    }

    @Test fun unsureAnswersStillFinishClose() {
        val random = Random(7)
        val errors = List(50) {
            val person = Person { _, _, level -> level + random.nextInt(-5, 6) >= 30 }
            person.test().left.map { it!! - 30 }
        }.flatten()
        assertEquals(0.0, errors.average(), 3.0)
        assertTrue(errors.count { it !in -8..8 } < errors.size / 20)
    }

    @Test fun guessingIsNoticed() {
        assertFalse(Person(guesses = true) { _, _, level -> level >= 20 }.test().reliable)
    }

    @Test fun stoppingPutsTheDeviceBack() {
        val person = Person { _, _, _ -> true }
        val button = Listener().apply { cancel() }
        assertThrows(Listener.Cancelled::class.java) {
            HearingTest.run(person, Headphones.OTHER, button::waitForPress, { 1 }) { _, _ -> }
        }
        assertEquals(listOf("begin", "stop", "end"), person.log)
    }

    @Test fun aLostConnectionStillTriesToPutTheDeviceBack() {
        val log = mutableListOf<String>()
        val broken = object : Tones {
            override fun begin() {}
            override fun play(right: Boolean, band: Int, level: Int) = throw java.io.IOException("lost")
            override fun stop() { log += "stop" }
            override fun end() { log += "end" }
        }
        assertThrows(java.io.IOException::class.java) { HearingTest.run(broken, Headphones.OTHER, { false }) { _, _ -> } }
        assertEquals(listOf("stop", "end"), log)
    }

    @Test fun playCommandHasTheFixedLayout() {
        val command = Protocol.playCommand(right = true, band = 3, level = 10)
        assertEquals("PLAY r 4 0.273300 0.000000 0.273300", command)
        assertEquals("0.273300", command.substring(9, 17))
        assertEquals("0.000000", command.substring(18, 26))
        assertEquals("0.273300", command.substring(27, 35))
        for (phones in Headphones.BUILT_IN) for (band in Eq.BANDS.indices) {
            val loudest = Protocol.playCommand(false, band, phones.maxLevel(band))
            assertEquals(35, loudest.length)
            assertTrue(loudest, loudest.takeLast(8).toFloat() <= 0.91f)
        }
        assertThrows(IllegalArgumentException::class.java) { Protocol.playCommand(true, 0, 67) }
    }

    @Test fun equalHearingNeedsNoEq() {
        val (left, right) = HearingTest.gains(HearingResult(List(8) { 20 }, List(8) { 20 }, true))
        assertEquals(List(8) { 0f }, left)
        assertEquals(left, right)
    }

    @Test fun aWeakerEarIsBoostedByHalf() {
        val loss = listOf(10, 10, 10, 15, 20, 25, 25, 20)
        val (left, right) = HearingTest.gains(HearingResult(List(8) { 10 }, loss, true))
        assertEquals(List(8) { 0f }, left)
        val bands = Eq.bands(right)
        Eq.BANDS.forEachIndexed { i, hz ->
            assertEquals("$hz", (loss[i] - 10) / 2.0, Eq.responseDb(bands, hz.toDouble()), 1.0)
        }
        val (_, worst) = HearingTest.gains(HearingResult(List(8) { 0 }, List(8) { null }, true))
        assertTrue(Eq.peakDb(Eq.bands(worst)) <= Eq.MAX_DB)
    }

    @Test fun normalHearingOnKnownHeadphonesOnlyNeedsTheirTuning() {
        val phones = Headphones.DT_990_PRO
        val levels = phones.expected.map { it + 15 }
        val (left, _) = HearingTest.gains(HearingResult(levels, levels, true, phones))
        Eq.BANDS.forEachIndexed { i, hz ->
            assertEquals("$hz", phones.tuning[i].toDouble(), Eq.responseDb(Eq.bands(left), hz.toDouble()), 1.0)
        }
    }

    @Test fun resultsSurviveSaving() {
        val result = HearingResult(List(8) { it }, List(8) { null }, false, Headphones.DT_990_PRO)
        assertEquals(result, Profiles.resultFromJson(Profiles.toJson(result)))
    }

    private companion object { const val GAP = 999L }
}
