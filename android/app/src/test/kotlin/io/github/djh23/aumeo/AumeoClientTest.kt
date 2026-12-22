package io.github.djh23.aumeo

import java.io.IOException
import java.net.ServerSocket
import java.net.Socket
import java.util.Collections
import kotlin.concurrent.thread
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertThrows
import org.junit.Test

class AumeoClientTest {
    private val sent: MutableList<String> = Collections.synchronizedList(mutableListOf())
    private var client: AumeoClient? = null

    /** A pretend device. [answer] returns the text to send back, or null for silence. */
    private fun connect(answer: (String) -> String?): AumeoClient {
        val server = ServerSocket(0)
        val phone = Socket("localhost", server.localPort)
        val device = server.accept()
        thread(isDaemon = true) {
            runCatching {
                device.getInputStream().bufferedReader().forEachLine { line ->
                    val command = line.substringBeforeLast(':')
                    sent += command
                    if (command == "DROP") return@forEachLine device.close()
                    answer(command)?.let {
                        val reply = "$it:${line.substringAfterLast(':')}\r\n".toByteArray()
                        device.getOutputStream().write(reply)
                    }
                }
            }
        }
        return AumeoClient(phone.getInputStream(), phone.getOutputStream(), 150) {
            phone.close()
            server.close()
        }.also { client = it }
    }

    private var stored = "1567966912784 "

    private fun normal(command: String): String? = when {
        command == "IFU" -> "IFU=N"
        command == "VER" -> "VER=59"
        command == "BAT" -> "BAT=69"
        command == "AOF" -> "AOF=1"
        command == "PRO" -> "PRO=$stored"
        // The real device keeps the end of this line too.
        command.startsWith("FE ") -> "OK".also { stored = "${command.drop(3)}:572" }
        else -> "OK"
    }

    @After fun close() { client?.close() }

    @Test fun encodesAsTheRealDeviceAccepted() {
        assertEquals("VER:237\r\n", String(Protocol.encode("VER")))
        assertEquals("FIL l -12.00 125 a:990\r\n", String(Protocol.encode("FIL l -12.00 125 a")))
    }

    @Test fun matchesAnswersByChecksum() {
        assertEquals("VER=59", Protocol.answerTo("VER", "VER=59:237"))
        assertEquals("PRO=20261222:572", Protocol.answerTo("PRO", "PRO=20261222:572:241"))
        assertNull(Protocol.answerTo("VER", "BAT=69:215"))
        assertNull(Protocol.answerTo("VER", "noise"))
    }

    @Test fun aProfileAlwaysHasAllFilters() {
        val commands = Protocol.storeCommands(listOf(Band(125, -12f), Band(4000, 3.5f, Width.NARROW)), emptyList(), 7)
        assertEquals(34, commands.size)
        assertEquals(listOf("BEGIN", "FB", "FIL l -12.00 125 a", "FIL l 3.50 4000 c", "FIL l 0.00 1000 a"), commands.take(5))
        assertEquals("FIL r 0.00 1000 a", commands[17])
        assertEquals(listOf("FE 7", "END"), commands.takeLast(2))
        assertEquals("FIL l 0.00 125 a", Protocol.storeCommands(listOf(Band(125, -0f)), emptyList(), 7)[2])
    }

    @Test fun readsInfo() {
        assertEquals(DeviceInfo("59", 69, 1567966912784, true), connect(::normal).info())
    }

    @Test fun theEffectStateIsOptional() {
        assertNull(connect { if (it == "AOF") null else normal(it) }.info().effectOn)
    }

    @Test fun aToneIsNeverRepeated() {
        val client = connect { if (it.startsWith("PLAY")) null else normal(it) }
        client.begin()
        assertThrows(NoAnswerException::class.java) { client.play(right = false, band = 0, level = 10) }
        assertEquals(listOf("BEGIN", "STOP", "PLAY l 1 0.342900 0.000000 0.342900"), sent.toList())
    }

    @Test fun aFilterIsNeverRepeated() {
        val client = connect { if (it.startsWith("FIL")) null else normal(it) }
        assertThrows(NoAnswerException::class.java) { client.store(emptyList(), emptyList(), 5) }
        assertEquals(listOf("BEGIN", "FB", "FIL l 0.00 1000 a", "PRO", "END"), sent.toList())
    }

    @Test fun storesAndChecks() {
        val progress = mutableListOf<Float>()
        connect(::normal).store(listOf(Band(125, -12f)), emptyList(), 20261222) { progress += it }
        assertEquals(Protocol.storeCommands(listOf(Band(125, -12f)), emptyList(), 20261222) + "PRO", sent.toList())
        assertEquals(1f, progress.last())
    }

    @Test fun failsIfTheDeviceKeptAnotherProfile() {
        val client = connect { if (it.startsWith("FE")) "OK" else normal(it) }
        assertThrows(IOException::class.java) { client.store(emptyList(), emptyList(), 5) }
    }

    @Test fun silenceIsRetriedThenEnded() {
        val client = connect { if (it == "FB") null else normal(it) }
        assertThrows(NoAnswerException::class.java) { client.store(emptyList(), emptyList(), 5) }
        assertEquals(listOf("BEGIN", "FB", "FB", "FB", "FB", "PRO", "END"), sent.toList())
    }

    @Test fun sendsNothingMoreInUpdateMode() {
        val client = connect { "IFU=Y" }
        assertThrows(IOException::class.java) { client.info() }
        assertEquals(listOf("IFU"), sent.toList())
    }

    @Test fun aLostLinkIsReportedAtOnce() {
        val client = connect(::normal)
        assertThrows(IOException::class.java) { client.ask("DROP") }
        assertEquals(1, sent.size)
    }
}
