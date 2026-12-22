package io.github.djh23.aumeo

import android.app.Application
import android.bluetooth.BluetoothDevice
import android.bluetooth.BluetoothManager
import android.content.Context
import android.content.IntentSender
import android.net.Uri
import android.os.Build
import android.provider.OpenableColumns
import android.util.Log
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.core.content.edit
import androidx.lifecycle.AndroidViewModel
import androidx.lifecycle.viewModelScope
import java.io.IOException
import kotlin.concurrent.thread
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

sealed interface Link {
    data object Off : Link
    data object Connecting : Link
    data class On(val info: DeviceInfo) : Link
}

sealed interface TestState {
    data object Intro : TestState
    data class Running(val right: Boolean, val done: Float) : TestState
    data class Finished(val result: HearingResult) : TestState
}

class AumeoViewModel(private val app: Application) : AndroidViewModel(app) {
    private val store = app.getSharedPreferences("profiles", Context.MODE_PRIVATE)
    private var client: AumeoClient? = null

    var profiles by mutableStateOf(load())
        private set
    var selectedId by mutableStateOf(profiles.first().id)
        private set
    var link by mutableStateOf<Link>(Link.Off)
        private set

    /** 0 to 1 while a profile is being sent, otherwise null. */
    var sending by mutableStateOf<Float?>(null)
        internal set
    /** Null when the hearing test is not open. */
    var test by mutableStateOf<TestState?>(null)
    private var listener: Listener? = null

    /** The headphones the user added. */
    var myHeadphones by mutableStateOf(loadHeadphones())
        private set
    var headphones by mutableStateOf(
        (Headphones.BUILT_IN + myHeadphones).find { it.id == store.getString(HEADPHONES, null) } ?: Headphones.OTHER
    )
        private set
    var lastResult by mutableStateOf(loadResult())
        private set

    /** Read from a file, and waiting for a name. */
    var newHeadphones by mutableStateOf<Headphones?>(null)
    var headphonesProblem by mutableStateOf<String?>(null)

    init { SpeedFix.load(app) }

    /** Whether to offer the fix for slow music. */
    var canFixSpeed by mutableStateOf(false)
        private set
    private var device: BluetoothDevice? = null

    var message by mutableStateOf<String?>(null)

    val selected get() = profiles.first { it.id == selectedId }

    /** True if the device has a profile that did not come from this app, which would be lost. */
    val wouldReplaceUnknown: Boolean
        get() {
            val number = (link as? Link.On)?.info?.profile ?: return false
            return number !in store.getStringSet(SENT, emptySet()).orEmpty().map(String::toLong)
        }

    private fun load(): List<Profile> {
        val text = store.getString(PROFILES, null)
        val saved = try {
            text?.let(Profiles::fromJson)
        } catch (e: Exception) {
            // Keep the unreadable text, so that nothing is lost for good.
            Log.e(TAG, "Could not read the profiles", e)
            store.edit { putString("$PROFILES-unreadable", text) }
            null
        }
        return saved?.takeIf { it.isNotEmpty() } ?: listOf(Profile(System.currentTimeMillis(), "Flat"))
    }

    private fun save(changed: List<Profile>) {
        profiles = changed
        store.edit { putString(PROFILES, Profiles.toJson(changed)) }
    }

    private fun replace(profile: Profile) = save(profiles.map { if (it.id == profile.id) profile else it })

    fun select(id: Long) { selectedId = id }

    /** Both in the order of [Eq.ALL_BANDS]. */
    fun setGains(left: List<Float>, right: List<Float>) = replace(
        selected.copy(
            left = left.drop(1).dropLast(1), extraLeft = listOf(left.first(), left.last()),
            right = right.drop(1).dropLast(1), extraRight = listOf(right.first(), right.last()), number = null,
        )
    )

    fun setExtraBands(on: Boolean) = replace(selected.copy(extraBands = on, number = null))

    fun setBalance(db: Float) = replace(selected.copy(balance = db, number = null))

    fun setCable(on: Boolean) = replace(selected.copy(cable = on, number = null))

    fun setAvoidDistortion(on: Boolean) = replace(selected.copy(avoidDistortion = on, number = null))

    fun chooseHeadphones(choice: Headphones) {
        headphones = choice
        store.edit { putString(HEADPHONES, choice.id) }
    }

    private fun loadHeadphones(): List<Headphones> = try {
        store.getString(MY_HEADPHONES, null)?.let(Profiles::headphonesFromJson).orEmpty()
    } catch (e: Exception) {
        Log.e(TAG, "Could not read the added headphones", e)
        emptyList()
    }

    private fun saveHeadphones(changed: List<Headphones>) {
        myHeadphones = changed
        store.edit { putString(MY_HEADPHONES, Profiles.headphonesToJson(changed)) }
    }

    /** Reads an AutoEq file. The user then names it. */
    fun openHeadphones(file: Uri) {
        viewModelScope.launch {
            try {
                newHeadphones = withContext(Dispatchers.IO) {
                    val name = app.contentResolver.query(file, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)
                        ?.use { if (it.moveToFirst()) it.getString(0) else null }.orEmpty()
                    val text = app.contentResolver.openInputStream(file)?.use { input ->
                        val bytes = ByteArray(MOST_BYTES)
                        var size = 0
                        while (size < MOST_BYTES) {
                            val read = input.read(bytes, size, MOST_BYTES - size)
                            if (read < 0) break
                            size += read
                        }
                        String(bytes, 0, size)
                    } ?: throw IOException("Nothing to read")
                    val label = name.substringBeforeLast('.')
                        .replace(Regex("""[ _-]*(EqualizerAPO[ _-]*)?GraphicEQ.*""", RegexOption.IGNORE_CASE), "")
                    Headphones.fromGraphicEq("${Headphones.MINE}${System.currentTimeMillis()}", label, text)
                }
            } catch (e: Exception) {
                Log.w(TAG, "Could not read the headphone file", e)
                headphonesProblem = "That is not an EqualizerAPO GraphicEq file from AutoEq."
            }
        }
    }

    fun addHeadphones(phones: Headphones) {
        saveHeadphones(myHeadphones + phones)
        chooseHeadphones(phones)
    }

    /** Only for headphones the user added. */
    fun setHardToDrive(on: Boolean) {
        if (headphones.builtIn) return
        val changed = headphones.copy(hardToDrive = on)
        saveHeadphones(myHeadphones.map { if (it.id == changed.id) changed else it })
        chooseHeadphones(changed)
    }

    fun removeHeadphones() {
        saveHeadphones(myHeadphones.filter { it.id != headphones.id })
        chooseHeadphones(Headphones.OTHER)
    }

    private fun loadResult(): HearingResult? = try {
        store.getString(RESULT, null)?.let(Profiles::resultFromJson)
    } catch (e: Exception) {
        Log.e(TAG, "Could not read the last hearing test", e)
        null
    }

    fun rename(name: String) = replace(selected.copy(name = name))

    /** Adds a copy of the selected profile and selects it. */
    fun addCopy(name: String) {
        val copy = selected.copy(id = System.currentTimeMillis(), name = name)
        save(profiles + copy)
        selectedId = copy.id
    }

    fun deleteSelected() {
        val rest = profiles - selected
        if (rest.isEmpty()) return
        selectedId = rest.first().id
        save(rest)
    }

    fun connect() {
        if (link != Link.Off) return
        val adapter = app.getSystemService(BluetoothManager::class.java)?.adapter
        if (adapter?.isEnabled != true) {
            message = "Turn on Bluetooth, then try again."
            return
        }
        val device = BluetoothLink.find(adapter)
        if (device == null) {
            message = "No paired Aumeo found. Pair it in your phone's Bluetooth settings first."
            return
        }
        link = Link.Connecting
        attempt("Could not connect. Check the Aumeo is on, in Bluetooth mode and not connected to another device.") {
            val opened = BluetoothLink.connect(device)
            client = opened
            val info = opened.info()
            withContext(Dispatchers.Main) {
                link = Link.On(info)
                this@AumeoViewModel.device = device
                fixSpeedIfLinked()
            }
        }
    }

    fun disconnect() {
        client?.close()
        client = null
        link = Link.Off
        canFixSpeed = false
    }

    fun send() {
        val open = client ?: return
        val on = link as? Link.On ?: return
        if (sending != null) return
        val profile = selected
        val number = System.currentTimeMillis()
        sending = 0f
        attempt("The profile was NOT saved on the Aumeo. Reconnect and send it again.") {
            // Noted first: if this is interrupted, the device may already have the number.
            val sent = store.getStringSet(SENT, emptySet()).orEmpty()
            store.edit { putStringSet(SENT, sent + number.toString()) }
            val (left, right) = Eq.filters(
                profile.used(rightEar = false), profile.used(rightEar = true), profile.avoidDistortion, profile.balance,
            ).let { (l, r) -> if (profile.cable) l to r else Eq.forBluetooth(l) to Eq.forBluetooth(r) }
            open.store(left, right, number) {
                viewModelScope.launch { if (sending != null) sending = it }
            }
            withContext(Dispatchers.Main) {
                link = Link.On(on.info.copy(profile = number, effectOn = true))
                // Not if it was edited while it was being sent.
                profiles.find { it.id == profile.id }
                    ?.takeIf { it.copy(name = profile.name) == profile }
                    ?.let { replace(it.copy(number = number)) }
                message = "\"${profile.name}\" is on the Aumeo."
            }
        }
    }

    fun startTest() {
        val open = client ?: return
        if (sending != null || test is TestState.Running) return
        val phones = headphones
        val button = Listener().also { listener = it }
        test = TestState.Running(right = false, done = 0f)
        attempt("The hearing test stopped. If music stays silent, turn the Aumeo off and on.") {
            val result = try {
                // The lock lets closeWhenIdle() wait for the end.
                synchronized(open) {
                    HearingTest.run(open, phones, button::waitForPress) { right, done ->
                        viewModelScope.launch {
                            if (test is TestState.Running) test = TestState.Running(right, done)
                        }
                    }
                }
            } catch (_: Listener.Cancelled) {
                null
            }
            withContext(Dispatchers.Main) {
                test = result?.let(TestState::Finished)
                if (result != null) {
                    lastResult = result
                    store.edit { putString(RESULT, Profiles.toJson(result)) }
                }
                if (result == null) message = "Hearing test stopped. Nothing was changed."
            }
        }
    }

    fun pressHeard() { listener?.press() }

    fun cancelTest() { listener?.cancel() }

    /** Adds the test's result as a new profile, without sending it. */
    fun keepTestResult() {
        val result = (test as? TestState.Finished)?.result ?: return
        val (left, right) = HearingTest.gains(result)
        val taken = profiles.map { it.name }
        val base = if (result.headphones.id == Headphones.OTHER.id) "Hearing test" else result.headphones.label
        val name = generateSequence(1) { it + 1 }.map { if (it == 1) base else "$base $it" }.first { it !in taken }
        val made = Profile(System.currentTimeMillis(), name, left, right, avoidDistortion = true)
        save(profiles + made)
        selectedId = made.id
        test = null
        message = "Profile added. Send it to the Aumeo to hear it."
    }

    /** Links the app to the Aumeo, so that Android lets it change the music's sample rate. */
    fun linkForSpeedFix(ask: (IntentSender) -> Unit) {
        val target = device ?: return
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) return
        try {
            SpeedFix.link(app, target, ask, onLinked = ::fixSpeedIfLinked) { reason ->
                message = "Could not link the Aumeo: $reason"
            }
        } catch (e: Exception) {
            Log.w(TAG, "Could not link", e)
            message = "$SET_BY_HAND (${e.javaClass.simpleName})"
        }
    }

    private fun fixSpeedIfLinked() {
        val target = device ?: return
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) return
        viewModelScope.launch {
            val check = withContext(Dispatchers.IO) {
                if (!SpeedFix.isLinked(app, target)) return@withContext null
                try {
                    SpeedFix.keepWatching(app, target)
                } catch (e: Exception) {
                    Log.w(TAG, "The speed fix will only run when the app connects", e)
                }
                SpeedFix.check(app, target)
            }
            canFixSpeed = check == null && link is Link.On
            message = when (check?.outcome) {
                null, SpeedFix.Outcome.ALREADY_RIGHT -> return@launch
                SpeedFix.Outcome.FIXED -> "Music now plays at the right speed (44.1 kHz)."
                SpeedFix.Outcome.REFUSED -> SET_BY_HAND + check.reason?.let { " ($it)" }.orEmpty()
                SpeedFix.Outcome.NO_MUSIC_LINK ->
                    "The Aumeo is not connected for music, so its sample rate was not checked."
            }
        }
    }

    /** Runs [work] in the background. If it fails, disconnects and shows [failure]. */
    private fun attempt(failure: String, work: suspend () -> Unit) {
        viewModelScope.launch {
            try {
                withContext(Dispatchers.IO) { work() }
            } catch (e: IOException) {
                Log.w(TAG, failure, e)
                disconnect()
                message = failure
            } catch (e: SecurityException) {
                Log.w(TAG, failure, e)
                disconnect()
                message = "Allow the Nearby devices permission, then try again."
            } finally {
                sending = null
                if (test is TestState.Running) test = null
            }
        }
    }

    override fun onCleared() {
        cancelTest()
        // Wait for the device to be back in normal use before hanging up.
        client?.let { open -> thread { synchronized(open) { open.close() } } }
    }

    private companion object {
        const val TAG = "Aumeo"
        const val PROFILES = "profiles"
        const val SENT = "sent"
        const val HEADPHONES = "headphones"
        const val RESULT = "last-result"
        const val MY_HEADPHONES = "my-headphones"
        const val MOST_BYTES = 200_000
        const val SET_BY_HAND =
            "Your phone did not allow the speed fix. Set 44.1 kHz in Developer options instead."
    }
}
