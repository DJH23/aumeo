package io.github.djh23.aumeo

import android.annotation.SuppressLint
import android.bluetooth.BluetoothA2dp
import android.bluetooth.BluetoothAdapter
import android.bluetooth.BluetoothCodecConfig
import android.bluetooth.BluetoothCodecStatus
import android.bluetooth.BluetoothDevice
import android.bluetooth.BluetoothManager
import android.bluetooth.BluetoothProfile
import android.companion.AssociationInfo
import android.companion.AssociationRequest
import android.companion.BluetoothDeviceFilter
import android.companion.CompanionDeviceManager
import android.companion.ObservingDevicePresenceRequest
import android.content.Context
import android.content.IntentSender
import android.os.Build
import android.util.Log
import androidx.annotation.RequiresApi
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.core.content.edit
import java.util.concurrent.CompletableFuture
import java.util.concurrent.TimeUnit

/** What happened to the music's sample rate the last time it was checked. */
data class SpeedCheck(val outcome: SpeedFix.Outcome, val time: Long, val reason: String?)

/**
 * The device plays Bluetooth music at 44.1 kHz whatever the phone sends, so 48 kHz sounds slow.
 * This asks the phone to send 44.1 kHz. Android allows that only for an app linked to the device
 * as a "companion", through methods that are not part of the public API. Some phones may refuse.
 *
 * Phones forget the choice when the device disconnects, so [SpeedService] repeats it.
 */
@SuppressLint("MissingPermission")
object SpeedFix {
    enum class Outcome { ALREADY_RIGHT, FIXED, REFUSED, NO_MUSIC_LINK }

    const val PREFERENCES = "speed"
    private const val LAST = "last"

    /** For the screen. Null until [load] or a check. */
    var latest by mutableStateOf<SpeedCheck?>(null)
        private set

    fun load(context: Context) { latest = lastCheck(context) }

    private fun lastCheck(context: Context): SpeedCheck? {
        val parts = context.getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE)
            .getString(LAST, null)?.split('|', limit = 3) ?: return null
        val outcome = Outcome.entries.find { it.name == parts[0] } ?: return null
        return SpeedCheck(outcome, parts.getOrNull(1)?.toLongOrNull() ?: return null, parts.getOrNull(2)?.ifEmpty { null })
    }

    fun save(context: Context, check: SpeedCheck) {
        context.getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE)
            .edit { putString(LAST, "${check.outcome}|${check.time}|${check.reason.orEmpty()}") }
        latest = check
    }

    /** Checks the sample rate, corrects it if needed, and remembers what happened. Never throws. */
    @RequiresApi(Build.VERSION_CODES.TIRAMISU)
    @Synchronized
    fun check(context: Context, device: BluetoothDevice): SpeedCheck {
        val check = try {
            val adapter = context.getSystemService(BluetoothManager::class.java).adapter
            SpeedCheck(apply(context, adapter, device), System.currentTimeMillis(), null)
        } catch (e: Exception) {
            // Hidden methods wrap the real reason.
            Log.w("Aumeo", "Could not set the sample rate", e)
            SpeedCheck(Outcome.REFUSED, System.currentTimeMillis(), (e.cause ?: e).javaClass.simpleName)
        }
        // The music link often comes up a moment later, and is then checked again.
        if (check.outcome != Outcome.NO_MUSIC_LINK) save(context, check)
        return check
    }

    /** Asks Android to start [SpeedService] whenever the device connects, even if the app is closed. */
    @RequiresApi(Build.VERSION_CODES.TIRAMISU)
    fun keepWatching(context: Context, device: BluetoothDevice) {
        val manager = manager(context) ?: return
        val link = manager.myAssociations.find { it.isFor(device) } ?: return
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.BAKLAVA) {
            manager.startObservingDevicePresence(
                ObservingDevicePresenceRequest.Builder().setAssociationId(link.id).build()
            )
        } else {
            @Suppress("DEPRECATION")
            manager.startObservingDevicePresence(device.address)
        }
    }

    @RequiresApi(Build.VERSION_CODES.TIRAMISU)
    private fun AssociationInfo.isFor(device: BluetoothDevice) =
        deviceMacAddress?.toString().equals(device.address, ignoreCase = true)

    @RequiresApi(Build.VERSION_CODES.TIRAMISU)
    fun isLinked(context: Context, device: BluetoothDevice): Boolean =
        manager(context)?.myAssociations.orEmpty().any { it.isFor(device) }

    /** Shows Android's own question. [ask] must open it. */
    @RequiresApi(Build.VERSION_CODES.TIRAMISU)
    fun link(
        context: Context,
        device: BluetoothDevice,
        ask: (IntentSender) -> Unit,
        onLinked: () -> Unit,
        onFailed: (String) -> Unit,
    ) {
        val manager = manager(context) ?: return onFailed("not supported")
        val filter = BluetoothDeviceFilter.Builder().setAddress(device.address).build()
        val request = AssociationRequest.Builder().addDeviceFilter(filter).setSingleDevice(true).build()
        manager.associate(request, context.mainExecutor, object : CompanionDeviceManager.Callback() {
            override fun onAssociationPending(intentSender: IntentSender) = ask(intentSender)
            override fun onAssociationCreated(associationInfo: AssociationInfo) = onLinked()
            override fun onFailure(error: CharSequence?) = onFailed(error?.toString() ?: "unknown reason")
        })
    }

    /** Blocks for a few seconds at most. Throws if the phone does not allow it. */
    @RequiresApi(Build.VERSION_CODES.TIRAMISU)
    private fun apply(context: Context, adapter: BluetoothAdapter, device: BluetoothDevice): Outcome {
        val ready = CompletableFuture<BluetoothProfile>()
        val listener = object : BluetoothProfile.ServiceListener {
            override fun onServiceConnected(profile: Int, proxy: BluetoothProfile) { ready.complete(proxy) }
            override fun onServiceDisconnected(profile: Int) {}
        }
        check(adapter.getProfileProxy(context, listener, BluetoothProfile.A2DP)) { "No music service" }
        val music = ready.get(5, TimeUnit.SECONDS)
        try {
            val now = codec(music, device) ?: return Outcome.NO_MUSIC_LINK
            if (now.sampleRate == BluetoothCodecConfig.SAMPLE_RATE_44100) return Outcome.ALREADY_RIGHT
            val wanted = BluetoothCodecConfig.Builder()
                .setCodecType(now.codecType)
                .setCodecPriority(BluetoothCodecConfig.CODEC_PRIORITY_HIGHEST)
                .setSampleRate(BluetoothCodecConfig.SAMPLE_RATE_44100)
                .setBitsPerSample(now.bitsPerSample)
                .setChannelMode(now.channelMode)
                .setCodecSpecific1(now.codecSpecific1)
                .build()
            BluetoothA2dp::class.java
                .getMethod("setCodecConfigPreference", BluetoothDevice::class.java, BluetoothCodecConfig::class.java)
                .invoke(music, device, wanted)
            repeat(10) {
                Thread.sleep(400)
                if (codec(music, device)?.sampleRate == BluetoothCodecConfig.SAMPLE_RATE_44100) return Outcome.FIXED
            }
            return Outcome.REFUSED
        } finally {
            adapter.closeProfileProxy(BluetoothProfile.A2DP, music)
        }
    }

    @RequiresApi(Build.VERSION_CODES.TIRAMISU)
    private fun codec(music: BluetoothProfile, device: BluetoothDevice): BluetoothCodecConfig? {
        val status = BluetoothA2dp::class.java.getMethod("getCodecStatus", BluetoothDevice::class.java)
            .invoke(music, device) as BluetoothCodecStatus?
        return status?.codecConfig
    }

    private fun manager(context: Context) = context.getSystemService(CompanionDeviceManager::class.java)
}
