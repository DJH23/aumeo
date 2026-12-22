package io.github.djh23.aumeo

import java.io.Closeable
import java.io.IOException
import java.io.InputStream
import java.io.OutputStream
import java.util.concurrent.LinkedBlockingQueue
import java.util.concurrent.TimeUnit
import kotlin.concurrent.thread

class NoAnswerException(command: String) : IOException("The Aumeo did not answer $command")

/** [effectOn] is null if the device does not say. */
data class DeviceInfo(val firmware: String, val battery: Int?, val profile: Long?, val effectOn: Boolean?)

/**
 * Talks to the device over an open serial link, one command at a time.
 * Every call blocks, so use it from a background thread. [onClose] must close the link.
 */
class AumeoClient(
    private val input: InputStream,
    private val output: OutputStream,
    private val waitMs: Long = 4000,
    private val onClose: () -> Unit,
) : Closeable, Tones {
    private val lines = LinkedBlockingQueue<String>()
    @Volatile private var closed = false

    init {
        thread(isDaemon = true, name = "aumeo-reader") { read() }
    }

    private fun read() {
        try {
            input.bufferedReader(Charsets.US_ASCII).forEachLine { lines.put(it) }
        } catch (_: IOException) {
            // The link closed.
        }
        closed = true
        lines.put("") // wakes up a waiting ask()
    }

    @Synchronized
    fun ask(command: String, tries: Int = TRIES): String {
        repeat(tries) {
            if (closed) throw IOException("The connection closed")
            output.write(Protocol.encode(command))
            output.flush()
            val end = System.nanoTime() + TimeUnit.MILLISECONDS.toNanos(waitMs)
            while (true) {
                val line = lines.poll(end - System.nanoTime(), TimeUnit.NANOSECONDS) ?: break
                if (closed && lines.isEmpty()) throw IOException("The connection closed")
                Protocol.answerTo(command, line)?.let { return it }
            }
        }
        throw NoAnswerException(command)
    }

    /** Throws if the device is in firmware update mode, where nothing else should be sent. */
    fun info(): DeviceInfo {
        if (value(ask("IFU")) != "N") throw IOException("The Aumeo is in firmware update mode")
        return DeviceInfo(value(ask("VER")), value(ask("BAT")).toIntOrNull(), profileNumber(), effectOn())
    }

    /** AumeoHub never asks this, so it may go unanswered. */
    private fun effectOn(): Boolean? = try {
        when (value(ask("AOF", tries = 1))) { "1" -> true; "0" -> false; else -> null }
    } catch (_: NoAnswerException) {
        null
    }

    fun profileNumber(): Long? = value(ask("PRO")).substringBefore(':').trim().toLongOrNull()

    /** Stores a profile, and returns only once the device reports it as the current one. */
    @Synchronized
    fun store(left: List<Band>, right: List<Band>, number: Long, onProgress: (Float) -> Unit = {}) {
        val commands = Protocol.storeCommands(left, right, number)
        var ended = false
        try {
            commands.forEachIndexed { i, command ->
                // Never repeat a filter: the device counts them, and a 16th for one ear would
                // overwrite other memory.
                expectOk(command, tries = if (command.startsWith("FIL")) 1 else TRIES)
                ended = command == "END"
                onProgress((i + 1f) / commands.size)
            }
        } finally {
            // PRO reloads the saved profile, so that END does not apply half of the new one.
            if (!ended) for (command in listOf("PRO", "END")) runCatching { ask(command, tries = 1) }
        }
        if (profileNumber() != number) throw IOException("The Aumeo did not keep the profile")
    }

    override fun begin() {
        expectOk("BEGIN")
        stop() // so that the first tone does not start at an old level
    }

    // Not repeated, because without an answer the tone may already be playing.
    override fun play(right: Boolean, band: Int, level: Int) =
        expectOk(Protocol.playCommand(right, band, level), tries = 1)

    override fun stop() = expectOk("STOP")

    override fun end() = expectOk("END")

    private fun expectOk(command: String, tries: Int = TRIES) {
        val answer = ask(command, tries)
        if (answer != "OK") throw IOException("The Aumeo answered $answer to $command")
    }

    override fun close() = onClose()

    private fun value(answer: String) = answer.substringAfter('=').trim()

    private companion object {
        const val TRIES = 4
    }
}
