package io.github.djh23.aumeo

import android.bluetooth.BluetoothA2dp
import android.bluetooth.BluetoothDevice
import android.bluetooth.BluetoothProfile
import android.companion.AssociationInfo
import android.companion.CompanionDeviceService
import android.companion.DevicePresenceEvent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.os.Build
import android.util.Log
import androidx.annotation.RequiresApi
import java.util.concurrent.Executors
import java.util.concurrent.ScheduledFuture
import java.util.concurrent.TimeUnit

/**
 * Keeps music at the right speed. Android runs this while the Aumeo is connected, even if the app
 * is closed. See [SpeedFix].
 */
@RequiresApi(Build.VERSION_CODES.TIRAMISU)
class SpeedService : CompanionDeviceService() {
    private val worker = Executors.newSingleThreadScheduledExecutor()
    private var next: ScheduledFuture<*>? = null

    /** Changes made since the Aumeo connected. Limited, so that this never fights the phone for long. */
    @Volatile private var changes = 0

    /** The rate can only be set once music is connected, and the phone may change it later. */
    private val receiver = object : BroadcastReceiver() {
        override fun onReceive(context: Context, intent: Intent) {
            val device = intent.getParcelableExtra(BluetoothDevice.EXTRA_DEVICE, BluetoothDevice::class.java) ?: return
            if (!SpeedFix.isLinked(context, device)) return
            if (intent.action == BluetoothA2dp.ACTION_CONNECTION_STATE_CHANGED) {
                changes = 0
                val state = intent.getIntExtra(BluetoothProfile.EXTRA_STATE, -1)
                if (state != BluetoothProfile.STATE_CONNECTED) return
            }
            checkSoon(device)
        }
    }

    override fun onCreate() {
        super.onCreate()
        val filter = IntentFilter(BluetoothA2dp.ACTION_CONNECTION_STATE_CHANGED)
        filter.addAction(CODEC_CHANGED)
        // Exported because Bluetooth is a separate app. Any app could send these, but only to cause a check.
        registerReceiver(receiver, filter, RECEIVER_EXPORTED)
    }

    /** Android 13 to 15. */
    @Deprecated("Replaced in Android 16")
    override fun onDeviceAppeared(link: AssociationInfo) = checkLinked()

    /** Android 16 and newer. */
    @RequiresApi(Build.VERSION_CODES.BAKLAVA)
    override fun onDevicePresenceEvent(event: DevicePresenceEvent) {
        if (event.event == DevicePresenceEvent.EVENT_BT_CONNECTED) checkLinked()
    }

    private fun checkLinked() {
        val adapter = getSystemService(android.bluetooth.BluetoothManager::class.java)?.adapter ?: return
        try {
            BluetoothLink.find(adapter)?.takeIf { SpeedFix.isLinked(this, it) }?.let(::checkSoon)
        } catch (e: SecurityException) {
            Log.w("Aumeo", "No Bluetooth permission", e)
        }
    }

    /** Waits a moment, so that several events in a row cause one check. */
    @Synchronized
    private fun checkSoon(device: BluetoothDevice) {
        if (worker.isShutdown || changes >= MOST_CHANGES) return
        next?.cancel(false)
        next = worker.schedule({
            val outcome = SpeedFix.check(this, device).outcome
            if (outcome == SpeedFix.Outcome.FIXED || outcome == SpeedFix.Outcome.REFUSED) changes++
        }, 1500, TimeUnit.MILLISECONDS)
    }

    override fun onDestroy() {
        unregisterReceiver(receiver)
        synchronized(this) { worker.shutdown() }
        super.onDestroy()
    }

    private companion object {
        const val MOST_CHANGES = 5
        /** BluetoothA2dp.ACTION_CODEC_CONFIG_CHANGED, which is not public. */
        const val CODEC_CHANGED = "android.bluetooth.a2dp.profile.action.CODEC_CONFIG_CHANGED"
    }
}
