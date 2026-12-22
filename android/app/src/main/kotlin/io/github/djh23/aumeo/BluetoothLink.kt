package io.github.djh23.aumeo

import android.annotation.SuppressLint
import android.bluetooth.BluetoothAdapter
import android.bluetooth.BluetoothDevice
import android.bluetooth.BluetoothSocket
import java.io.IOException
import java.util.UUID

/** Finding and connecting to the device. The caller must hold the Bluetooth permission. */
@SuppressLint("MissingPermission")
object BluetoothLink {
    private val SERIAL_PORT = UUID.fromString("00001101-0000-1000-8000-00805F9B34FB")

    /** The paired Aumeo, or null. */
    fun find(adapter: BluetoothAdapter): BluetoothDevice? =
        adapter.bondedDevices.firstOrNull { it.name.orEmpty().contains("aumeo", ignoreCase = true) }

    /** Blocks until connected. */
    fun connect(device: BluetoothDevice): AumeoClient {
        val socket = try {
            open(device.createRfcommSocketToServiceRecord(SERIAL_PORT))
        } catch (_: IOException) {
            open(device.createInsecureRfcommSocketToServiceRecord(SERIAL_PORT))
        }
        return AumeoClient(socket.inputStream, socket.outputStream, onClose = socket::close)
    }

    private fun open(socket: BluetoothSocket): BluetoothSocket = try {
        socket.apply { connect() }
    } catch (e: IOException) {
        socket.close()
        throw e
    }
}
