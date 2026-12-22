package io.github.djh23.aumeo

import androidx.activity.compose.BackHandler
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.safeDrawingPadding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.selection.selectable
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.LinearProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.RadioButton
import androidx.compose.material3.Surface
import androidx.compose.material3.Switch
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalUriHandler
import androidx.compose.ui.platform.LocalView
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.unit.dp

@Composable
fun HearingTestScreen(model: AumeoViewModel) {
    val state = model.test ?: return
    var choosing by rememberSaveable { mutableStateOf(false) }
    if (choosing && state == TestState.Intro) {
        HeadphonePicker(model) { choosing = false }
        return
    }
    BackHandler { if (state is TestState.Running) model.cancelTest() else model.test = null }
    Surface(Modifier.fillMaxSize()) {
        Column(
            Modifier.safeDrawingPadding().verticalScroll(rememberScrollState()).padding(24.dp),
            verticalArrangement = Arrangement.spacedBy(16.dp),
        ) {
            Text("Hearing test", style = MaterialTheme.typography.headlineMedium)
            when (state) {
                TestState.Intro -> Intro(model) { choosing = true }
                is TestState.Running -> Running(state, model)
                is TestState.Finished -> Finished(state.result, model)
            }
        }
    }
}

@Composable
private fun Intro(model: AumeoViewModel, onChoose: () -> Unit) {
    Text("This takes about 4 minutes. Sit somewhere quiet, pause your music and put your headphones on.")
    Text("You will hear short tones, first in the left ear and then in the right. They start very quiet.")
    Text("Press the button each time you hear a tone, even if it is very faint. Long silences are normal.")
    Text("Do not turn the dial during the test. Stop if any tone is uncomfortable.")
    Text(
        "This is for adjusting music. It is not a medical test.",
        style = MaterialTheme.typography.bodySmall,
    )
    Text("Which headphones are you using?", style = MaterialTheme.typography.titleMedium)
    OutlinedButton(onChoose, Modifier.fillMaxWidth()) {
        Text(model.headphones.label, Modifier.weight(1f))
        Text("Change")
    }
    if (model.headphones.id == Headphones.OTHER.id) {
        Text("The result will include the sound of your headphones. Choosing the exact model is more accurate.")
    }
    if (!model.headphones.builtIn) {
        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            Text("Hard to drive (about 250 ohms or more)", Modifier.weight(1f))
            Switch(
                model.headphones.hardToDrive, model::setHardToDrive,
                Modifier.semantics { contentDescription = "Hard to drive" },
            )
        }
        TextButton(model::removeHeadphones) { Text("Remove these headphones") }
    }
    if (model.headphones.hardToDrive) {
        Text("Tones can get louder with this choice. Do not use it with other headphones.")
    }
    Button(model::startTest, Modifier.fillMaxWidth()) { Text("Start") }
    model.lastResult?.let {
        TextButton({ model.test = TestState.Finished(it) }, Modifier.fillMaxWidth()) { Text("See the last result") }
    }
    TextButton({ model.test = null }, Modifier.fillMaxWidth()) { Text("Back") }
}

/** Every known model, with a search box. */
@Composable
private fun HeadphonePicker(model: AumeoViewModel, close: () -> Unit) {
    BackHandler(onBack = close)
    var search by rememberSaveable { mutableStateOf("") }
    val words = search.lowercase().split(' ', '-').filter { it.isNotEmpty() }
    // "hd600" and "HD 600" should both find it.
    fun matches(phones: Headphones): Boolean {
        val name = phones.label.lowercase().filter(Char::isLetterOrDigit)
        return words.all { word -> word.filter(Char::isLetterOrDigit) in name }
    }
    fun choose(phones: Headphones) {
        model.chooseHeadphones(phones)
        close()
    }
    val found = (model.myHeadphones + Headphones.BUILT_IN.drop(1)).filter(::matches)
    Surface(Modifier.fillMaxSize()) {
        LazyColumn(Modifier.safeDrawingPadding(), contentPadding = PaddingValues(24.dp)) {
            item {
                Text("Your headphones", style = MaterialTheme.typography.headlineMedium)
                OutlinedTextField(
                    search, { search = it }, Modifier.fillMaxWidth().padding(vertical = 12.dp),
                    label = { Text("Search") }, singleLine = true,
                )
            }
            // First, so that it is easy to find.
            item { Choice(Headphones.OTHER, model, ::choose) }
            items(found, key = { it.id }) { Choice(it, model, ::choose) }
            item {
                if (found.isEmpty()) Text("No match. You can add it below.", Modifier.padding(vertical = 8.dp))
                AddHeadphones(model, close)
                TextButton(close, Modifier.fillMaxWidth()) { Text("Back") }
            }
        }
    }
}

@Composable
private fun Choice(phones: Headphones, model: AumeoViewModel, choose: (Headphones) -> Unit) {
    val selected = phones.id == model.headphones.id
    Row(
        Modifier.fillMaxWidth().selectable(selected, role = Role.RadioButton) { choose(phones) }.padding(vertical = 10.dp),
        verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp),
    ) {
        RadioButton(selected, null)
        Text(phones.label)
    }
}

@Composable
private fun AddHeadphones(model: AumeoViewModel, onAdded: () -> Unit) {
    var open by rememberSaveable { mutableStateOf(false) }
    val web = LocalUriHandler.current
    val picker = rememberLauncherForActivityResult(ActivityResultContracts.OpenDocument()) { file ->
        model.headphonesProblem = null
        file?.let(model::openHeadphones)
    }
    if (!open) {
        TextButton({ open = true }) { Text("Not here? Add my headphones") }
        return
    }
    Card(Modifier.fillMaxWidth()) {
        Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            Text("Add your headphones", style = MaterialTheme.typography.titleMedium)
            Text("1. On autoeq.app, choose your exact headphones. Leave the other settings alone.")
            Text("2. As the equalizer app, choose \"EqualizerAPO GraphicEq\", then download the file.")
            Text("3. Come back here and choose that file.")
            model.headphonesProblem?.let { Text(it, color = MaterialTheme.colorScheme.error) }
            TextButton({ web.openUri("https://autoeq.app") }) { Text("Open autoeq.app") }
            Button({ picker.launch(arrayOf("*/*")) }) { Text("Choose the file") }
            TextButton({ open = false; model.headphonesProblem = null }) { Text("Cancel") }
        }
    }
    model.newHeadphones?.let { new ->
        NameDialog(
            "Name these headphones", null, new.label, { model.newHeadphones = null },
        ) { name ->
            model.addHeadphones(new.copy(label = name))
            onAdded()
        }
    }
}

@Composable
private fun Running(state: TestState.Running, model: AumeoViewModel) {
    val view = LocalView.current
    DisposableEffect(view) {
        view.keepScreenOn = true
        onDispose { view.keepScreenOn = false }
    }
    Text(if (state.right) "Right ear" else "Left ear", style = MaterialTheme.typography.titleLarge)
    LinearProgressIndicator({ state.done }, Modifier.fillMaxWidth())
    Button(model::pressHeard, Modifier.fillMaxWidth().height(240.dp)) {
        Text("I hear it", style = MaterialTheme.typography.headlineMedium)
    }
    TextButton(model::cancelTest, Modifier.fillMaxWidth()) { Text("Stop the test") }
}

@Composable
private fun Finished(result: HearingResult, model: AumeoViewModel) {
    if (!result.reliable) {
        Text(
            "The button was often pressed when no tone was playing, so this result may be wrong. " +
                "Consider taking the test again.",
            color = MaterialTheme.colorScheme.error,
        )
    }
    Text("${if (result.headphones.id == Headphones.OTHER.id) "Headphones not listed" else result.headphones.label}. The quietest level you heard. Lower is better.")
    Column {
        TableRow("", "Left", "Right")
        Eq.BANDS.forEachIndexed { i, hz ->
            TableRow(if (hz < 1000) "$hz Hz" else "${hz / 1000} kHz", level(result.left[i]), level(result.right[i]))
        }
    }
    Text("These numbers only compare your ears and tones with each other. They are not clinic results.")
    Button(model::keepTestResult, Modifier.fillMaxWidth()) { Text("Make a profile from this") }
    TextButton({ model.test = TestState.Intro }, Modifier.fillMaxWidth()) { Text("Test again") }
    TextButton({ model.test = null }, Modifier.fillMaxWidth()) { Text("Close") }
}

private fun level(value: Int?) = value?.toString() ?: "Not heard"

@Composable
private fun TableRow(vararg cells: String) {
    Row(Modifier.fillMaxWidth().padding(vertical = 4.dp)) {
        cells.forEach { Text(it, Modifier.weight(1f)) }
    }
}
