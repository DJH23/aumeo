package io.github.djh23.aumeo

import org.junit.Assert.assertEquals
import org.junit.Assert.assertThrows
import org.junit.Assert.assertTrue
import org.junit.Test

class EqTest {
    private val flat = List(8) { 0f }

    @Test fun flatChangesNothing() {
        assertEquals(0.0, Eq.peakDb(Eq.bands(flat)), 1e-9)
    }

    @Test fun aBandHasItsGainAtItsFrequency() {
        assertEquals(6.0, Eq.responseDb(listOf(Band(1000, 6f)), 1000.0), 1e-6)
        assertEquals(-12.0, Eq.responseDb(listOf(Band(8000, -12f)), 8000.0), 1e-6)
    }

    @Test fun oneBandIsNotReduced() {
        val gains = flat.toMutableList().also { it[3] = 6f; it[0] = -12f }
        assertEquals(gains, Eq.bands(gains).map { it.gainDb })
    }

    @Test fun boostsThatAddUpAreLimited() {
        assertTrue(Eq.peakDb(Eq.BANDS.map { Band(it, 12f) }) > 13)
        for (gains in listOf(List(8) { 12f }, List(8) { if (it % 2 == 0) 12f else -12f }, List(8) { 99f })) {
            assertTrue(Eq.peakDb(Eq.bands(gains)) <= Eq.MAX_DB)
        }
    }

    @Test fun avoidingDistortionKeepsTheShapeAndTheBalance() {
        val left = listOf(5.5f, 9f, 0.5f, 0f, 0.5f, 8f, 8f, 9.5f)
        val right = listOf(3f, 0f, -4f, 0f, 0f, 6f, 2f, 0f)
        val (l, r) = Eq.filters(left, right, avoidDistortion = true)
        val by = Eq.peakDb(Eq.bands(left))
        for ((gains, sent) in listOf(left to l, right to r)) {
            assertEquals(Protocol.FILTERS_PER_EAR, sent.size)
            assertTrue("${Eq.peakDb(sent)}", Eq.peakDb(sent) < 0.5)
            for (hz in listOf(40, 60, 90, 125, 180, 250, 350, 500, 700, 1000, 1400, 2000, 2800, 4000, 5600, 8000, 12000, 16000)) {
                val wanted = Eq.responseDb(Eq.bands(gains), hz.toDouble()) - by
                assertEquals("$hz Hz", wanted, Eq.responseDb(sent, hz.toDouble()), 2.5)
            }
        }
    }

    @Test fun balanceOnlyTurnsOneEarDown() {
        val left = listOf(5.5f, 9f, 0.5f, 0f, 0.5f, 8f, 8f, 9.5f)
        val right = listOf(3f, 0f, -4f, 0f, 0f, 6f, 2f, 0f)
        val points = listOf(60, 125, 250, 500, 1000, 2000, 4000, 8000, 12000)
        fun level(bands: List<Band>) = points.map { Eq.responseDb(bands, it.toDouble()) }.average()
        for (balance in listOf(0.5f, 3f, 10f)) {
            val (l, r) = Eq.filters(left, right, avoidDistortion = false, balance = balance)
            assertEquals(Eq.bands(right), r)
            assertEquals(balance.toDouble(), level(Eq.bands(left)) - level(l), 0.5 + balance * 0.05)
            val (l2, r2) = Eq.filters(left, right, avoidDistortion = false, balance = -balance)
            assertEquals(Eq.bands(left), l2)
            assertEquals(balance.toDouble(), level(Eq.bands(right)) - level(r2), 0.5 + balance * 0.05)

            // Together with Avoid distortion: nothing is boosted, and the ears still differ by the balance.
            for (side in listOf(balance, -balance)) {
                val (a, b) = Eq.filters(left, right, avoidDistortion = true, balance = side)
                assertTrue("${Eq.peakDb(a)}", Eq.peakDb(a) < 0.5)
                assertTrue("${Eq.peakDb(b)}", Eq.peakDb(b) < 0.5)
                val change = (level(b) - level(a)) - (level(Eq.bands(right)) - level(Eq.bands(left)))
                assertEquals(side.toDouble(), change, 1.0)
                assertTrue((a + b).all { it.gainDb in -24f..12f })
            }
        }
    }

    @Test fun nothingIsLoweredWithoutABoost() {
        val gains = List(8) { -3f }
        assertEquals(Eq.bands(gains) to Eq.bands(flat), Eq.filters(gains, flat, avoidDistortion = true))
    }

    @Test fun extraBandsAreSentAndAvoidDistortion() {
        val gains = listOf(8f) + List(8) { 0f } + 6f
        assertEquals(Eq.ALL_BANDS, Eq.bands(gains).map { it.hz })
        val (sent, _) = Eq.filters(gains, List(10) { 0f }, avoidDistortion = true)
        assertEquals(Protocol.FILTERS_PER_EAR, sent.size)
        assertTrue("${Eq.peakDb(sent)}", Eq.peakDb(sent) < 0.5)
        val by = Eq.peakDb(Eq.bands(gains))
        for (hz in listOf(40, 50, 63, 125, 500, 1000, 4000, 12000, 16000)) assertEquals(
            "$hz Hz", Eq.responseDb(Eq.bands(gains), hz.toDouble()) - by, Eq.responseDb(sent, hz.toDouble()), 2.5,
        )
    }

    /** What the device does with [bands]: it designs for 48 kHz, then plays at [rate]. */
    private fun played(bands: List<Band>, hz: Double, rate: Double) = bands.sumOf { band ->
        val a = Math.pow(10.0, band.gainDb / 40.0)
        val w0 = 2 * Math.PI * band.hz / 48000
        val alpha = Math.sin(w0) / (2 * band.width.q)
        val w = 2 * Math.PI * hz / rate
        fun size(c0: Double, c2: Double) = Math.hypot(
            c0 - 2 * Math.cos(w0) * Math.cos(w) + c2 * Math.cos(2 * w),
            -2 * Math.cos(w0) * Math.sin(w) + c2 * Math.sin(2 * w),
        )
        20 * Math.log10(size(1 + alpha * a, 1 - alpha * a) / size(1 + alpha / a, 1 - alpha / a))
    }

    @Test fun bandsLandOnTheirLabels() {
        for (hz in Eq.ALL_BANDS) {
            val wanted = listOf(Band(hz, 6f, Width.VERY_NARROW))
            fun peak(sent: List<Band>, rate: Double) =
                (0..4000).map { hz * (0.8 + it / 10000.0) }.filter { it < rate / 2 }.maxBy { played(sent, it, rate) }
            assertEquals("Bluetooth", 1.0, peak(Eq.forBluetooth(wanted), 44100.0) / hz, 0.01)
            assertEquals("Cable", 1.0, peak(wanted, 48000.0) / hz, 0.01)
            // The fault this corrects.
            assertEquals("Uncorrected", 0.919, peak(wanted, 44100.0) / hz, 0.01)
        }
    }

    @Test fun nothingSentIsTooHighOrTooLoudEitherWay() {
        val gains = listOf(12f, 5.5f, 9f, 0.5f, 0f, 0.5f, 8f, 8f, 9.5f, 12f)
        for (avoid in listOf(true, false)) {
            val sent = Eq.filters(gains, gains, avoid).first
            val limit = if (avoid) 0.6 else 12.5
            for ((bands, rate) in listOf(Eq.forBluetooth(sent) to 44100.0, sent to 48000.0)) {
                assertTrue(bands.all { it.hz < 24000 })
                val loudest = (0..400).maxOf { played(bands, 20.0 * Math.pow(1000.0, it / 400.0), rate) }
                assertTrue("$loudest", loudest <= limit)
            }
        }
    }

    @Test fun oldProfilesStillLoad() {
        val old = """[{"id":1,"name":"Old","left":[0,0,0,0,0,0,0,1],"right":[0,0,0,0,0,0,0,0],"number":5}]"""
        assertEquals(Profile(1, "Old", left = List(7) { 0f } + 1f, number = null), Profiles.fromJson(old).single())
    }

    @Test fun nonsenseIsRefused() {
        assertThrows(IllegalArgumentException::class.java) { Eq.bands(flat.map { Float.NaN }) }
        assertThrows(IllegalArgumentException::class.java) { Eq.bands(listOf(1f)) }
    }

    @Test fun profilesSurviveSaving() {
        val profiles = listOf(
            Profile(1, "Música \"1\"", left = flat.map { -3.5f }, number = 1567966912784, avoidDistortion = true, balance = -2.5f,
                extraBands = true, extraLeft = listOf(1f, 2f), extraRight = listOf(-3f, 4.5f), cable = true),
            Profile(2, "Flat"),
        )
        assertEquals(profiles, Profiles.fromJson(Profiles.toJson(profiles)))
    }
}
