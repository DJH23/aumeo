<img src="docs/images/icon.png" width="96" alt="Aumeo EQ icon">

# Aumeo EQ

**A free Android app that brings the Aumeo V.1 headphone device back to life.**

The Aumeo is a small box that sits between your phone and your wired headphones, and adjusts music to suit each of your ears. The maker appears to have stopped supporting it. This app replaces the maker's AumeoHub app. It needs no account and has no internet access.

| Equaliser | Your headphones | Hearing test | Result |
|---|---|---|---|
| <img src="docs/images/equaliser.png" width="190" alt="A separate equaliser for each ear"> | <img src="docs/images/headphones.png" width="190" alt="A searchable list of headphones"> | <img src="docs/images/hearing-test.png" width="190" alt="The hearing test, with one large button"> | <img src="docs/images/result.png" width="190" alt="The quietest level heard in each ear"> |

> [!NOTE]
> This is an unofficial hobby project. It has only been tried on one Aumeo V.1 (firmware 59) and one Android phone. The hearing test is for adjusting music. It is not a medical test.

## What it does

- **Hearing test.** Takes about 4 minutes, using tones made by the Aumeo itself. The result becomes a sound profile for your ears.
- **Equaliser for each ear.** Eight bands from 125 Hz to 12 kHz, plus optional 50 Hz and 16 kHz.
- **Headphone correction.** Choose from over 60 wired models, or add your own.
- **Balance.** Makes one ear quieter if the other sounds too soft.
- **Avoid distortion.** Turns other sounds down instead of boosting.
- **Slow music fix.** Asks your phone for the sample rate the Aumeo needs.
- **Bluetooth or cable.** Keeps the bands at the right frequencies for either.
- **Profiles.** Keep as many as you like on your phone. The Aumeo holds one at a time, and keeps it when it is switched off.

## Fixes compared with the original app

These problems came up while studying the maker's app, AumeoHub, and testing the Aumeo. Aumeo EQ was written from scratch to avoid them.

| Problem | Aumeo EQ |
|---|---|
| Music over Bluetooth could play slowly, with brief speed-ups | Asks the phone for the right sample rate each time the Aumeo connects |
| Over Bluetooth, every EQ band landed about 8% too low. The Aumeo's firmware causes this, and AumeoHub did not correct it | Sends corrected frequencies, so each band lands on its label. See [Bluetooth or cable](#bluetooth-or-cable) |
| AumeoHub's hearing test started each ear at the loudest level | Starts quiet and rises in small steps |
| AumeoHub had no limit on boosts. In a search of possible results, some reached +40 dB | Boosts never add up to more than 12 dB |
| AumeoHub repeated a filter command if the Aumeo did not answer, which can overwrite its memory | Never repeats one. The transfer stops, and you send the profile again |
| AumeoHub sent the wrong width for some filters | Sends the width it calculated with |
| AumeoHub's firmware menu sent downloads without checking them, even if they were cut short | Has no firmware menu |

## What you need

- An Aumeo V.1
- A phone with Android 8 or newer (Android 13 or newer for the slow music fix)
- Wired headphones or earphones

There is no iPhone version.

## Install

1. On your phone, download the latest APK from [Releases](https://github.com/DJH23/aumeo/releases).
2. Open it. Android may ask you to allow installs from your browser.
3. Pair the Aumeo in your phone's Bluetooth settings.

## Get started

**Turn the volume down first**, on both the phone and the Aumeo.

1. Open Aumeo EQ and tap **Connect**. Allow the Nearby devices permission if asked.
2. Tap **Hearing test** and choose your headphones.
3. Sit somewhere quiet and tap **Start**. Press the button each time you hear a tone.
4. Tap **Make a profile from this**, then **Send** at the bottom of the screen.
5. Play music and raise the volume slowly with the Aumeo's dial.

Take the test again for each pair of headphones you use.

> [!WARNING]
> Sending a profile replaces the one on the Aumeo, which cannot be read back. The app asks first if that profile came from somewhere else.

## If something is wrong

**Music sounds slow, with brief speed-ups.** Your phone is probably sending 48 kHz, but the Aumeo plays Bluetooth music at 44.1 kHz. Connect in the app and tap **Music sounds slow? Fix it**. After that, it should run by itself each time the Aumeo connects. This worked on the phone tested, but some phones may refuse. If it does not work:

- On Xiaomi phones, allow **Autostart** for the app.
- Or, while the Aumeo is connected, open Developer options and set **Bluetooth audio sample rate** to **44.1 kHz**. Your phone may forget this when the Aumeo disconnects.

**It will not connect.** Check that the Aumeo is on, in Bluetooth mode, and not connected to another phone or computer.

**The profile makes no difference.** The effect may be off. Press the Aumeo's dial to turn it on.

**It is too quiet.** Raise the volume with the dial. If that is not enough, turn the volume down, turn off **Avoid distortion** and send the profile again.

**The hearing test stopped and music is silent.** Turn the Aumeo off and on.

## Bluetooth or cable

Below the equaliser, each profile has a **Music arrives by** choice. Leave it on **Bluetooth** unless your music reaches the Aumeo through a cable. If you change it, send the profile again.

**Why it matters:** the Aumeo always works out its EQ as if music arrived at 48,000 samples a second. That is right by cable, but Bluetooth music plays at 44,100. Without a correction, everything shifts down by about 8%, so the 1 kHz slider would really change about 920 Hz.

With **Bluetooth**, the app sends slightly higher frequencies to cancel this out. With **Cable**, it sends them unchanged. If you use both, make a copy of your profile with **New** and set one to each.

This comes from reading the maker's firmware files. It has not been measured on a device.

**Updating from version 0.5?** Send your profile again. The Aumeo keeps the old frequencies until you do.

## Your headphones are not listed

1. In the hearing test, tap **Change**, then **Not here? Add my headphones** at the bottom of the list.
2. On [autoeq.app](https://autoeq.app), find your exact model and choose **EqualizerAPO GraphicEq** as the equalizer app.
3. Download the file and open it in Aumeo EQ.

To suggest a model for everyone, [open an issue](https://github.com/DJH23/aumeo/issues).

## Good to know

- Headphone corrections are estimates.
- The hearing test cannot set 50 Hz or 16 kHz, because the Aumeo has no test tones for them. That is why they are off by default.
- **Do not use the old AumeoHub app's firmware menu.** A failed update could break the Aumeo for good. Aumeo EQ never changes the firmware.

## For developers

The app is written in Kotlin with Jetpack Compose. You need JDK 17 and the Android SDK.

```bash
cd android
./gradlew testDebugUnitTest assembleDebug
```

An app you build yourself has a different signature, so uninstall the released one first. That deletes its profiles.

| Folder | What is in it |
|---|---|
| `android/` | The app and its tests |
| `docs/` | [PROTOCOL.md](docs/PROTOCOL.md): how to talk to the Aumeo over Bluetooth, and what is still unknown |
| `tools/` | Python scripts for asking the Aumeo questions and for making the headphone list |

**Never send the `FWU` command.** The maker's firmware files show that it erases the bootloader. Read [the protocol notes](docs/PROTOCOL.md) before sending anything to a device.

## Credits and licence

- Headphone corrections come from [AutoEq](https://github.com/jaakkopasanen/AutoEq) by Jaakko Pasanen (MIT License), based mostly on measurements by oratory1990.
- The code in this repository is under the [MIT License](LICENSE).
- Aumeo and AumeoHub belong to their owners. This project is not connected with them.
