package io.github.djh23.aumeo

import android.content.ActivityNotFoundException
import android.content.Intent
import android.provider.Settings
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ExperimentalLayoutApi
import androidx.compose.foundation.layout.FlowRow
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.FilterChip
import androidx.compose.material3.LinearProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Slider
import androidx.compose.material3.Surface
import androidx.compose.material3.SnackbarHost
import androidx.compose.material3.SnackbarHostState
import androidx.compose.material3.Switch
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.semantics.stateDescription
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import java.text.DateFormat
import java.util.Locale
import kotlin.math.roundToInt

private enum class Dialog { NEW, RENAME, DELETE, REPLACE }

@Composable
fun AumeoScreen(model: AumeoViewModel, onConnect: () -> Unit, onFixSpeed: () -> Unit) {
    AumeoTheme {
        val snackbar = remember { SnackbarHostState() }
        var dialog by rememberSaveable { mutableStateOf<Dialog?>(null) }
        LaunchedEffect(model.message) {
            model.message?.let {
                model.message = null
                snackbar.showSnackbar(it)
            }
        }
        if (model.test != null) {
            HearingTestScreen(model)
            return@AumeoTheme
        }
        Scaffold(
            snackbarHost = { SnackbarHost(snackbar) },
            // Always in sight, with the progress of a transfer.
            bottomBar = { SendBar(model) { if (model.wouldReplaceUnknown) dialog = Dialog.REPLACE else model.send() } },
        ) { padding ->
            Column(
                Modifier.padding(padding).verticalScroll(rememberScrollState()).padding(16.dp),
                verticalArrangement = Arrangement.spacedBy(16.dp),
            ) {
                BrandHeader()
                DeviceCard(model, onConnect)
                if (model.canFixSpeed) {
                    TextButton(onFixSpeed) { Text("Music sounds slow? Fix it") }
                } else SpeedFix.latest?.let { SpeedStatus(it, model) }
                OutlinedButton(
                    { model.test = TestState.Intro }, Modifier.fillMaxWidth(),
                    enabled = model.link is Link.On && model.sending == null,
                ) { Text(if (model.link is Link.On) "Hearing test" else "Connect to take the hearing test") }
                ProfilePicker(model) { dialog = it }
                Equaliser(model)
            }
        }
        dialog?.let { Dialogs(it, model) { dialog = null } }
    }
}

@Composable
private fun DeviceCard(model: AumeoViewModel, onConnect: () -> Unit) {
    Card(Modifier.fillMaxWidth()) {
        Row(Modifier.padding(16.dp), verticalAlignment = Alignment.CenterVertically) {
            val link = model.link
            Column(Modifier.weight(1f)) {
                Text("Aumeo", style = MaterialTheme.typography.titleLarge)
                Text(
                    when (link) {
                        Link.Off -> "Not connected"
                        Link.Connecting -> "Connecting..."
                        is Link.On -> {
                            val stored = model.profiles.find { it.number != null && it.number == link.info.profile }
                            "Battery ${link.info.battery ?: "?"}%  ·  Firmware ${link.info.firmware}\n" +
                                "Profile: ${stored?.name ?: if (model.wouldReplaceUnknown) "not one saved here" else "an earlier version"}" +
                                if (link.info.effectOn == false) "\nEffect off: press the dial to turn it on" else ""
                        }
                    }
                )
            }
            if (link is Link.On) TextButton(model::disconnect, enabled = model.sending == null) { Text("Disconnect") }
            else if (link == Link.Connecting) CircularProgressIndicator(Modifier.size(32.dp))
            else Button(onConnect) { Text("Connect") }
        }
    }
}

@Composable
private fun SpeedStatus(check: SpeedCheck, model: AumeoViewModel) {
    val context = LocalContext.current
    val time = remember(check) { DateFormat.getDateTimeInstance(DateFormat.SHORT, DateFormat.SHORT).format(check.time) }
    val refused = check.outcome == SpeedFix.Outcome.REFUSED
    Column {
        Text(
            when (check.outcome) {
                SpeedFix.Outcome.FIXED -> "Music speed: corrected automatically"
                SpeedFix.Outcome.REFUSED ->
                    "Music speed: the phone refused the fix" + check.reason?.let { " ($it)" }.orEmpty()
                else -> "Music speed: right"
            } + ", $time",
            style = MaterialTheme.typography.bodySmall,
            color = if (refused) MaterialTheme.colorScheme.error else MaterialTheme.colorScheme.onSurfaceVariant,
        )
        if (refused) TextButton({
            try {
                context.startActivity(Intent(Settings.ACTION_APPLICATION_DEVELOPMENT_SETTINGS))
            } catch (_: ActivityNotFoundException) {
                model.message = "Turn on Developer options in your phone's settings first."
            }
        }) { Text("Set 44.1 kHz by hand") }
    }
}

@OptIn(ExperimentalLayoutApi::class)
@Composable
private fun ProfilePicker(model: AumeoViewModel, open: (Dialog) -> Unit) {
    Column {
        Text("Profiles", style = MaterialTheme.typography.titleMedium)
        FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            model.profiles.forEach {
                FilterChip(it.id == model.selectedId, { model.select(it.id) }, { Text(it.name) })
            }
        }
        Row {
            TextButton({ open(Dialog.NEW) }) { Text("New") }
            TextButton({ open(Dialog.RENAME) }) { Text("Rename") }
            TextButton({ open(Dialog.DELETE) }, enabled = model.profiles.size > 1) { Text("Delete") }
        }
    }
}

@Composable
private fun Equaliser(model: AumeoViewModel) {
    var right by rememberSaveable { mutableStateOf(false) }
    var both by rememberSaveable { mutableStateOf(false) }
    val profile = model.selected
    val shown = profile.allBands(right)
    val gains = profile.used(right)

    fun change(new: List<Float>) = model.setGains(
        left = if (both || !right) new else profile.allBands(rightEar = false),
        right = if (both || right) new else profile.allBands(rightEar = true),
    )

    Column {
        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            FilterChip(!right, { right = false }, { Text("Left ear") })
            FilterChip(right, { right = true }, { Text("Right ear") })
        }
        Row(verticalAlignment = Alignment.CenterVertically) {
            Text("Change both ears", Modifier.weight(1f))
            Switch(both, { both = it }, Modifier.semantics { contentDescription = "Change both ears" })
        }
        if (both && profile.used(rightEar = false) != profile.used(rightEar = true)) {
            Text(
                "The ears are different now. Moving a slider copies this ear to the other one.",
                style = MaterialTheme.typography.bodySmall,
            )
        }
        Eq.ALL_BANDS.forEachIndexed { i, hz ->
            val enabled = profile.extraBands || hz in Eq.BANDS
            val dim = if (enabled) Color.Unspecified else MaterialTheme.colorScheme.onSurface.copy(alpha = 0.38f)
            val name = if (hz < 1000) "$hz Hz" else "${hz / 1000} kHz"
            val value = if (enabled) db(shown[i] + 0f, "%+.1f dB") else "Off"
            Row(verticalAlignment = Alignment.CenterVertically) {
                Text(name, Modifier.width(64.dp), color = dim)
                Slider(
                    if (enabled) shown[i] else 0f,
                    { new ->
                        val half = (new * 2).roundToInt() / 2f
                        if (half != shown[i]) change(shown.toMutableList().also { it[i] = half })
                    },
                    Modifier.weight(1f).semantics {
                        contentDescription = name
                        stateDescription = value
                    },
                    enabled = enabled,
                    valueRange = Eq.MIN_DB..Eq.MAX_DB,
                )
                Text(value, Modifier.width(76.dp), color = dim, textAlign = TextAlign.End)
            }
        }
        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            Text("Music arrives by", Modifier.weight(1f))
            FilterChip(!profile.cable, { model.setCable(false) }, { Text("Bluetooth") })
            FilterChip(profile.cable, { model.setCable(true) }, { Text("Cable") })
        }
        TextButton({ change(List(Eq.ALL_BANDS.size) { 0f }) }) { Text("Reset to flat") }

        Row(verticalAlignment = Alignment.CenterVertically) {
            Text("Use 50 Hz and 16 kHz", Modifier.weight(1f))
            Switch(
                profile.extraBands, model::setExtraBands,
                Modifier.semantics { contentDescription = "Use 50 Hz and 16 kHz" },
            )
        }
        Text(
            "Off by default because the Aumeo has no test tones for these two, so the hearing test cannot set them. " +
                "Turn them on to adjust them by ear.",
            style = MaterialTheme.typography.bodySmall,
        )

        val balance = when {
            profile.balance > 0 -> "Left ear ${db(profile.balance)} quieter"
            profile.balance < 0 -> "Right ear ${db(-profile.balance)} quieter"
            else -> "Centre"
        }
        Text("Balance: $balance")
        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            Text("Left")
            Slider(
                profile.balance,
                { new ->
                    val half = (new * 2).roundToInt() / 2f
                    if (half != profile.balance) model.setBalance(half)
                },
                Modifier.weight(1f).semantics {
                    contentDescription = "Balance"
                    stateDescription = balance
                },
                valueRange = -Eq.MAX_BALANCE_DB..Eq.MAX_BALANCE_DB,
            )
            Text("Right")
        }

        Row(verticalAlignment = Alignment.CenterVertically) {
            Text("Avoid distortion", Modifier.weight(1f))
            Switch(
                profile.avoidDistortion, model::setAvoidDistortion,
                Modifier.semantics { contentDescription = "Avoid distortion" },
            )
        }
        val sent = remember(gains) { Eq.bands(gains) }
        val down = remember(profile) {
            Eq.turnedDown(
                profile.used(rightEar = false), profile.used(rightEar = true), profile.avoidDistortion, profile.balance,
            )
        }
        val peak = remember(sent) { Eq.peakDb(sent) } - if (right) down.second else down.first
        val limited = sent.map { it.gainDb } != gains
        val lowerBy = maxOf(down.first, down.second)
        if (profile.avoidDistortion) {
            Text(
                "Turns other sounds down instead of boosting." +
                    if (lowerBy >= 1) " Parts of the music get up to ${lowerBy.roundToInt()} dB quieter. " +
                        "Use the dial to make up for it." else "",
                style = MaterialTheme.typography.bodySmall,
            )
        } else if (peak >= 1) {
            Text(
                "Up to ${peak.roundToInt()} dB louder in this ear. Start with the volume low. " +
                    "Loud music may distort." +
                    if (limited) " Boosts will be reduced to stay within ${Eq.MAX_DB.roundToInt()} dB." else "",
                color = MaterialTheme.colorScheme.error,
            )
        }
    }
}

private fun db(value: Float, format: String = "%.1f dB") = String.format(Locale.getDefault(), format, value)

@Composable
private fun SendBar(model: AumeoViewModel, onSend: () -> Unit) {
    val link = model.link
    val sending = model.sending
    val current = link is Link.On && model.selected.number != null && model.selected.number == link.info.profile
    Surface(color = MaterialTheme.colorScheme.surfaceContainer, shadowElevation = 8.dp) {
        Column(
            Modifier.fillMaxWidth().navigationBarsPadding().padding(horizontal = 16.dp, vertical = 12.dp),
            verticalArrangement = Arrangement.spacedBy(8.dp),
        ) {
            if (sending != null) {
                Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                    CircularProgressIndicator(Modifier.size(24.dp), strokeWidth = 3.dp)
                    Text("Sending to the Aumeo", Modifier.weight(1f), style = MaterialTheme.typography.titleMedium)
                    Text("${(sending * 100).roundToInt()}%", style = MaterialTheme.typography.titleMedium)
                }
                LinearProgressIndicator({ sending }, Modifier.fillMaxWidth())
                Text("Keep the Aumeo on and close to the phone.", style = MaterialTheme.typography.bodySmall)
            } else Button(onSend, Modifier.fillMaxWidth(), enabled = link is Link.On && !current) {
                Text(
                    when {
                        current -> "On the Aumeo now"
                        link is Link.On -> "Send \"${model.selected.name}\" to the Aumeo"
                        else -> "Connect to send"
                    },
                    maxLines = 1, overflow = TextOverflow.Ellipsis,
                )
            }
        }
    }
}

@Composable
private fun Dialogs(dialog: Dialog, model: AumeoViewModel, close: () -> Unit) {
    val name = model.selected.name
    when (dialog) {
        Dialog.NEW -> NameDialog("New profile", "Starts as a copy of \"$name\".", "", close, model::addCopy)
        Dialog.RENAME -> NameDialog("Rename profile", null, name, close, model::rename)
        Dialog.DELETE -> ConfirmDialog(
            "Delete \"$name\"?", "This removes it from the phone. The Aumeo keeps its current sound.",
            "Delete", close, model::deleteSelected,
        )
        Dialog.REPLACE -> ConfirmDialog(
            "Replace the Aumeo's profile?",
            "It has a profile that did not come from this app. It cannot be read back, so it will be lost.",
            "Replace", close, model::send,
        )
    }
}

@Composable
internal fun NameDialog(title: String, note: String?, initial: String, close: () -> Unit, onSave: (String) -> Unit) {
    var name by rememberSaveable { mutableStateOf(initial) }
    AlertDialog(
        close,
        confirmButton = {
            TextButton({ onSave(name.trim()); close() }, enabled = name.isNotBlank()) { Text("Save") }
        },
        dismissButton = { TextButton(close) { Text("Cancel") } },
        title = { Text(title) },
        text = {
            Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                note?.let { Text(it) }
                OutlinedTextField(name, { name = it }, label = { Text("Name") }, singleLine = true)
            }
        },
    )
}

@Composable
private fun ConfirmDialog(title: String, text: String, action: String, close: () -> Unit, onConfirm: () -> Unit) {
    AlertDialog(
        close,
        confirmButton = { TextButton({ onConfirm(); close() }) { Text(action) } },
        dismissButton = { TextButton(close) { Text("Cancel") } },
        title = { Text(title) },
        text = { Text(text) },
    )
}
