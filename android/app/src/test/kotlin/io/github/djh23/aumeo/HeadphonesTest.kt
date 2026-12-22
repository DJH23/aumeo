package io.github.djh23.aumeo

import org.junit.Assert.assertEquals
import org.junit.Assert.assertThrows
import org.junit.Assert.assertTrue
import org.junit.Test

class HeadphonesTest {
    /** AutoEq's correction for the DT 990 Pro (oratory1990), cut down to a few points. */
    private val dt990 = "GraphicEQ: 20 -0.2; 63 -5.0; 125 -7.6; 250 -6.9; 500 -3.7; 1000 -4.9; " +
        "2000 -4.8; 4000 -6.4; 8000 -10.0; 12000 -12.6; 19871 -21.0"

    @Test fun readsAnAutoEqFile() {
        val phones = Headphones.fromGraphicEq("my-1", "Test", dt990)
        // The built-in entry was made with more measurements, so this only has to come close.
        phones.expected.zip(Headphones.DT_990_PRO.expected) { a, b -> assertEquals(b.toFloat(), a.toFloat(), 2f) }
        assertEquals(0f, phones.tuning[3])
        assertTrue("${phones.tuning}", phones.tuning[6] < -2)
        assertTrue(!phones.hardToDrive && !phones.builtIn)
    }

    @Test fun builtInHeadphonesAreSane() {
        val all = Headphones.BUILT_IN
        assertTrue(all.size > 50)
        assertEquals(all.size, all.map { it.id }.toSet().size)
        assertEquals(all.size, all.map { it.label }.toSet().size)
        assertEquals(Headphones.OTHER, all.first())
        for (phones in all) {
            assertTrue(phones.label, phones.builtIn && phones.tuning.all { it in -12f..12f })
            assertEquals(8, phones.expected.size)
            val result = HearingResult(List(8) { 10 }, List(8) { 10 }, true, phones)
            assertEquals(result, Profiles.resultFromJson(Profiles.toJson(result)))
        }
    }

    @Test fun volumeOfTheFileDoesNotMatter() {
        val points = listOf(20, 100, 1000, 3000, 6000, 9000, 12000, 16000, 20000)
        fun file(by: Int) = points.joinToString("; ", "GraphicEQ: ") { "$it ${it / 4000 - by}" }
        assertEquals(Headphones.fromGraphicEq("a", "a", file(0)), Headphones.fromGraphicEq("a", "a", file(9) + "\r\n"))
    }

    @Test fun otherFilesAreRefused() {
        for (text in listOf(
            "", "Preamp: -6.1 dB\nFilter 1: ON PK Fc 105 Hz Gain 6.7 dB Q 0.70", "GraphicEQ: ", "GraphicEQ: 20 1; 1000 2",
            dt990.replace("-4.9", "NaN"), dt990.replace("-4.9", "900"), dt990.replace("2000", "20"),
        )) assertThrows(text, IllegalArgumentException::class.java) { Headphones.fromGraphicEq("a", "a", text) }
    }

    @Test fun addedHeadphonesSurviveSaving() {
        val phones = Headphones.fromGraphicEq("my-1", "Año \"1\"", dt990).copy(hardToDrive = true)
        assertEquals(listOf(phones), Profiles.headphonesFromJson(Profiles.headphonesToJson(listOf(phones))))
        for (each in listOf(phones, Headphones.DT_990_PRO)) {
            val result = HearingResult(List(8) { 10 }, List(7) { 20 } + null, true, each)
            assertEquals(result, Profiles.resultFromJson(Profiles.toJson(result)))
        }
        // The format of version 0.3.
        val old = """{"left":[1,1,1,1,1,1,1,1],"right":[1,1,1,1,1,1,1,null],"reliable":true,"headphones":"DT_990_PRO"}"""
        assertEquals(Headphones.DT_990_PRO, Profiles.resultFromJson(old).headphones)
    }
}
