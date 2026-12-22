package io.github.djh23.aumeo

import android.content.Context
import android.graphics.Bitmap
import android.graphics.Canvas
import androidx.compose.ui.graphics.asAndroidBitmap
import androidx.compose.ui.semantics.SemanticsActions
import androidx.compose.ui.test.assertIsDisplayed
import androidx.compose.ui.test.assertIsNotEnabled
import androidx.compose.ui.test.captureToImage
import androidx.compose.ui.test.junit4.v2.createAndroidComposeRule
import androidx.compose.ui.test.onAllNodesWithText
import androidx.compose.ui.test.onLast
import androidx.compose.ui.test.onNodeWithContentDescription
import androidx.compose.ui.test.onNodeWithText
import androidx.compose.ui.test.onRoot
import androidx.compose.ui.test.performClick
import androidx.compose.ui.test.performScrollTo
import androidx.compose.ui.test.performSemanticsAction
import androidx.compose.ui.test.performTextInput
import androidx.lifecycle.ViewModelProvider
import java.io.File
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Rule
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.Robolectric
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config
import org.robolectric.annotation.GraphicsMode

/** Runs the real app on a simulated phone, without Bluetooth. */
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [35], qualifiers = "w400dp-h950dp-xhdpi")
@GraphicsMode(GraphicsMode.Mode.NATIVE)
class AppTest {
    @get:Rule val rule = createAndroidComposeRule<MainActivity>()

    /** The simulation keeps saved profiles from one test to the next. */
    @After fun forgetProfiles() {
        rule.activity.getSharedPreferences("profiles", Context.MODE_PRIVATE).edit().clear().commit()
        rule.activity.getSharedPreferences(SpeedFix.PREFERENCES, Context.MODE_PRIVATE).edit().clear().commit()
    }

    private fun set(slider: String, gain: Float) = rule.onNodeWithContentDescription(slider)
        .performScrollTo().performSemanticsAction(SemanticsActions.SetProgress) { it(gain) }

    @Test fun editsAProfileAndKeepsIt() {
        // Not through the name dialog: any dialog with a text box hangs this simulation.
        rule.runOnUiThread { ViewModelProvider(rule.activity)[AumeoViewModel::class.java].addCopy("Music") }
        rule.onNodeWithText("Music").assertIsDisplayed()
        set("4 kHz", 6f)
        rule.onNodeWithText("+6.0 dB").assertIsDisplayed()
        rule.onNodeWithText("Up to 6 dB louder", substring = true).assertExists()
        rule.onNodeWithText("Connect to send").assertIsNotEnabled()
        picture("app")

        // Only the left ear changed, and nothing is lost when the screen is rebuilt.
        rule.onNodeWithText("Right ear").performScrollTo().performClick()
        rule.onNodeWithText("+6.0 dB").assertDoesNotExist()
        rule.activityRule.scenario.recreate()
        rule.onNodeWithText("Left ear").performScrollTo().performClick()
        rule.onNodeWithText("+6.0 dB").assertExists()
    }

    @Test fun deletesAProfile() {
        rule.onNodeWithText("Delete").assertIsNotEnabled()
        rule.runOnUiThread { ViewModelProvider(rule.activity)[AumeoViewModel::class.java].addCopy("Music") }
        rule.onNodeWithText("Delete").performClick()
        rule.onNodeWithText("Delete \"Music\"?").assertIsDisplayed()
        rule.onAllNodesWithText("Delete").onLast().performClick()
        rule.onNodeWithText("Music").assertDoesNotExist()
        rule.onNodeWithText("Flat").assertIsDisplayed()
    }

    @Test fun keepsAHearingTestAsAProfile() {
        val model = ViewModelProvider(rule.activity)[AumeoViewModel::class.java]
        rule.onNodeWithText("Connect to take the hearing test").assertIsNotEnabled()
        rule.runOnUiThread { model.test = TestState.Intro }
        rule.onNodeWithText("Start").assertIsDisplayed()
        rule.onNodeWithText("Change").performScrollTo().performClick()
        picture("headphones")
        rule.onNodeWithText("Search").performTextInput("dt990")
        rule.onNodeWithText("Sony MDR-7506").assertDoesNotExist()
        rule.onNodeWithText(Headphones.DT_990_PRO.label).performClick()
        assertEquals(Headphones.DT_990_PRO, model.headphones)
        // Back on the first screen, which now names the new choice.
        rule.onNodeWithText("Start").assertExists()
        rule.onNodeWithText(Headphones.DT_990_PRO.label).assertExists()
        picture("test-intro")
        rule.runOnUiThread { model.test = TestState.Running(right = true, done = 0.6f) }
        rule.onNodeWithText("I hear it").assertIsDisplayed()
        picture("test-running")
        val right = listOf(10, 10, 10, 15, 25, 35, 40, null)
        rule.runOnUiThread { model.test = TestState.Finished(HearingResult(List(8) { 10 }, right, true)) }
        rule.onNodeWithText("Not heard").assertExists()
        picture("test-result")
        rule.onNodeWithText("Make a profile from this").performScrollTo().performClick()
        rule.waitForIdle()
        assertEquals("Hearing test", model.selected.name)
        assertEquals(List(8) { 0f }, model.selected.left)
        assertTrue(model.selected.right.last() > 5)
        assertTrue(model.selected.avoidDistortion)
        rule.onNodeWithText("Use the dial", substring = true).assertExists()
        picture("subtractive")
        assertEquals("Flat", model.profiles.first().name)
        rule.runOnUiThread {
            model.test = TestState.Finished(HearingResult(List(8) { 10 }, right, true, Headphones.DT_990_PRO))
            model.keepTestResult()
        }
        assertEquals(Headphones.DT_990_PRO.label, model.selected.name)
    }

    @Test fun boostsThatAddUpWarn() {
        for (hz in listOf("1 kHz", "2 kHz", "4 kHz")) set(hz, 12f)
        rule.onNodeWithText("Boosts will be reduced", substring = true).assertExists()
    }

    @Test fun balanceIsKeptAndExplained() {
        set("Balance", 2f)
        rule.onNodeWithText("Balance: Left ear 2.0 dB quieter").assertExists()
        val model = ViewModelProvider(rule.activity)[AumeoViewModel::class.java]
        assertEquals(2f, model.selected.balance)
        picture("balance")
        set("Balance", -3f)
        rule.onNodeWithText("Balance: Right ear 3.0 dB quieter").assertExists()
    }

    @Test fun usesAddedHeadphones() {
        val model = ViewModelProvider(rule.activity)[AumeoViewModel::class.java]
        rule.runOnUiThread {
            model.test = TestState.Intro
            model.addHeadphones(Headphones.DT_990_PRO.copy(id = "my-1", label = "Mine", hardToDrive = false))
        }
        rule.onNodeWithText("Tones can get louder", substring = true).assertDoesNotExist()
        rule.onNodeWithContentDescription("Hard to drive").performScrollTo().performClick()
        rule.onNodeWithText("Tones can get louder", substring = true).assertExists()
        assertTrue(model.myHeadphones.single().hardToDrive)
        rule.onNodeWithText("Change").performScrollTo().performClick()
        rule.onNodeWithText("Search").performTextInput("no such model")
        rule.onNodeWithText("Not here? Add my headphones").performClick()
        rule.onNodeWithText("Choose the file").assertExists()
        picture("add-headphones")
        rule.onNodeWithText("Back").performScrollTo().performClick()
        rule.onNodeWithText("Remove these headphones").performScrollTo().performClick()
        rule.onNodeWithText("Mine").assertDoesNotExist()
        assertEquals(Headphones.OTHER, model.headphones)
    }

    @Test fun extraBandsAreOffUntilTurnedOn() {
        val model = ViewModelProvider(rule.activity)[AumeoViewModel::class.java]
        rule.onNodeWithContentDescription("50 Hz").assertIsNotEnabled()
        rule.onNodeWithContentDescription("16 kHz").assertIsNotEnabled()
        assertEquals(8, model.selected.used(rightEar = false).size)
        picture("extra-off")
        rule.onNodeWithContentDescription("Use 50 Hz and 16 kHz").performScrollTo().performClick()
        set("50 Hz", 4f)
        set("16 kHz", -2f)
        assertEquals(listOf(4f) + List(8) { 0f } + -2f, model.selected.used(rightEar = false))
        assertEquals(List(10) { 0f }, model.selected.used(rightEar = true))
    }

    @Test fun choosesCableOrBluetooth() {
        val model = ViewModelProvider(rule.activity)[AumeoViewModel::class.java]
        assertEquals(false, model.selected.cable)
        rule.onNodeWithText("Cable").performScrollTo().performClick()
        assertTrue(model.selected.cable)
        picture("cable")
    }

    @Test fun sendingIsShownAtTheBottom() {
        val model = ViewModelProvider(rule.activity)[AumeoViewModel::class.java]
        rule.onNodeWithText("Connect to send").assertIsDisplayed()
        rule.runOnUiThread { model.sending = 0.45f }
        rule.onNodeWithText("Sending to the Aumeo").assertIsDisplayed()
        rule.onNodeWithText("45%").assertIsDisplayed()
        picture("sending")
        rule.runOnUiThread { model.sending = null }
        rule.onNodeWithText("Connect to send").assertIsDisplayed()
    }

    @Test fun icon() {
        val size = 432
        val bitmap = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888)
        rule.activity.getDrawable(R.mipmap.ic_launcher)!!.apply { setBounds(0, 0, size, size) }.draw(Canvas(bitmap))
        File("build/screenshots/icon.png").apply { parentFile!!.mkdirs() }.outputStream()
            .use { bitmap.compress(Bitmap.CompressFormat.PNG, 100, it) }
        assertTrue(bitmap.getPixel(size / 2, size / 4 * 3) != 0)
    }

    @Test fun showsWhatTheSpeedFixDid() {
        rule.runOnUiThread {
            SpeedFix.save(rule.activity, SpeedCheck(SpeedFix.Outcome.REFUSED, 1766400000000, "SecurityException"))
        }
        rule.onNodeWithText("refused the fix (SecurityException)", substring = true).assertExists()
        rule.onNodeWithText("Set 44.1 kHz by hand").assertExists()
        rule.runOnUiThread {
            SpeedFix.save(rule.activity, SpeedCheck(SpeedFix.Outcome.FIXED, 1766400000000, null))
        }
        rule.onNodeWithText("corrected automatically", substring = true).assertExists()
        rule.onNodeWithText("Set 44.1 kHz by hand").assertDoesNotExist()
        rule.runOnUiThread { SpeedFix.load(rule.activity) }
        assertEquals(SpeedCheck(SpeedFix.Outcome.FIXED, 1766400000000, null), SpeedFix.latest)
    }

    @Test fun speedServiceStartsAndStops() {
        Robolectric.buildService(SpeedService::class.java).create().destroy()
    }

    private fun picture(name: String) {
        val file = File("build/screenshots/$name.png").apply { parentFile!!.mkdirs() }
        file.outputStream().use {
            rule.onRoot().captureToImage().asAndroidBitmap().compress(Bitmap.CompressFormat.PNG, 100, it)
        }
    }
}
