package io.github.djh23.aumeo

import android.Manifest
import android.content.IntentSender
import android.content.pm.PackageManager
import android.os.Build
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.activity.result.IntentSenderRequest
import androidx.activity.result.contract.ActivityResultContracts
import androidx.activity.viewModels

class MainActivity : ComponentActivity() {
    private val model: AumeoViewModel by viewModels()

    private val askPermission =
        registerForActivityResult(ActivityResultContracts.RequestPermission()) { allowed ->
            if (allowed) model.connect()
            else model.message = "The app needs the Nearby devices permission to reach the Aumeo."
        }

    // Android reports the answer through SpeedFix.
    private val linkQuestion = registerForActivityResult(ActivityResultContracts.StartIntentSenderForResult()) {}

    private fun askToLink(question: IntentSender) =
        linkQuestion.launch(IntentSenderRequest.Builder(question).build())

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContent { AumeoScreen(model, onConnect = ::connect, onFixSpeed = { model.linkForSpeedFix(::askToLink) }) }
    }

    /** No tones while the app is out of sight. */
    override fun onStop() {
        super.onStop()
        if (!isChangingConfigurations) model.cancelTest()
    }

    private fun connect() {
        val permission = Manifest.permission.BLUETOOTH_CONNECT
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S ||
            checkSelfPermission(permission) == PackageManager.PERMISSION_GRANTED
        ) model.connect() else askPermission.launch(permission)
    }
}
