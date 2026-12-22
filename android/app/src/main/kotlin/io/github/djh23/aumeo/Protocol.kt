package io.github.djh23.aumeo

import java.util.Locale

/**
 * The text protocol of the AumeoHub app, confirmed on an Aumeo V.1 with firmware 59.
 * See docs/PROTOCOL.md.
 */
object Protocol {
    const val FILTERS_PER_EAR = 15

    fun checksum(command: String): Int = command.sumOf { it.code }

    /** A command as sent: the text, the sum of its character codes, and a line end. */
    fun encode(command: String): ByteArray =
        "$command:${checksum(command)}\r\n".toByteArray(Charsets.US_ASCII)

    /** The text of [line] if it answers [command], or null. An answer repeats its checksum. */
    fun answerTo(command: String, line: String): String? {
        val text = line.trim()
        val split = text.lastIndexOf(':')
        if (split < 0 || text.substring(split + 1) != checksum(command).toString()) return null
        return text.substring(0, split).trim()
    }

    /** The commands that store a whole profile. Each one needs an answer before the next. */
    fun storeCommands(left: List<Band>, right: List<Band>, number: Long): List<String> =
        listOf("BEGIN", "FB") + filters('l', left) + filters('r', right) + listOf("FE $number", "END")

    /**
     * The maker's correction for each test tone, in the order of [Eq.BANDS], from AumeoHub.
     * It makes tones of the same level about as easy to hear. The last tone is 12.5 kHz.
     */
    private val TONE_BASE = listOf(0.2429, 0.1627, 0.1872, 0.1733, 0.1649, 0.0434, 0.1611, 0.3096)

    /** Keeps every tone at least 9 dB below the loudest the device can make. AumeoHub allows 4 dB. */
    fun loudestLevel(band: Int): Int = (91 - TONE_BASE[band] * 100).toInt()

    /**
     * Plays a test tone. The device reads these numbers from fixed places, so each one must be
     * exactly 8 characters. The last two limit the dial: it can turn a tone down, but not up.
     */
    fun playCommand(right: Boolean, band: Int, level: Int): String {
        require(level in 0..loudestLevel(band)) { "Unsafe tone level" }
        val loudness = String.format(Locale.ENGLISH, "%.6f", TONE_BASE[band] + level / 100.0)
        return "PLAY ${if (right) 'r' else 'l'} ${band + 1} $loudness 0.000000 $loudness"
    }

    private fun filters(ear: Char, bands: List<Band>): List<String> {
        require(bands.size <= FILTERS_PER_EAR) { "Too many bands" }
        val unused = List(FILTERS_PER_EAR - bands.size) { Band(1000, 0f) }
        return (bands + unused).map { filter(ear, it) }
    }

    private fun filter(ear: Char, band: Band): String {
        // Adding zero turns -0.0 into 0.0.
        val gain = String.format(Locale.ENGLISH, "%.2f", band.gainDb + 0f)
        return "FIL $ear $gain ${band.hz} ${band.width.letter}"
    }
}

/** How wide a band is. The device knows only these four. */
enum class Width(val letter: Char, val q: Double) {
    WIDE('b', 0.8), NORMAL('a', 1.41), NARROW('c', 2.0), VERY_NARROW('d', 4.0)
}

data class Band(val hz: Int, val gainDb: Float, val width: Width = Width.NORMAL)
