# Aumeo Audio — Patched Companion App

**Decompiled and patched source for the ULTRASONE Aumeo Audio companion Android app (v1.0.0 Beta 2).**

The [Aumeo Audio](https://web.archive.org/web/2018*/aumeo.audio) was a personal hearing-profile device that clipped onto your headphone cable and EQ'd audio in real-time based on a per-ear audiometric test. The company (Acecomm Group / Moshi Audio) shut down, taking the registration server with it. Without the server the official app refuses to function, bricking every unit still in use.

This repository contains the full apktool-decompiled smali source with patches that restore functionality on modern Android devices **without any server dependency**.

---

## Patches Applied

### 1. Registration / Login Bypass
The app originally required account creation and login against `api.aumeo.audio` (now dead). Patched to skip the registration/login flow entirely and proceed directly to the main activity.

**Files:** `LoginActivity.smali`, `RegisterActivity.smali`, `SplashActivity.smali`

### 2. Bluetooth LE Permissions for Android 12+
Android 12 (API 31) introduced the `BLUETOOTH_CONNECT` and `BLUETOOTH_SCAN` runtime permissions. The original app predates this and crashes on scan/connect. Patched to:
- Declare `BLUETOOTH_CONNECT` and `BLUETOOTH_SCAN` in the manifest with `android:maxSdkVersion` removed
- Request these permissions at runtime before BLE operations

**Files:** `AndroidManifest.xml`, `AumeoDeviceFinderActivity.smali`, `AumeoControlSyncService.smali`

### 3. Local Tone Generation (AudioTrack)
The hearing test requires playing pure tones at specific frequencies and volumes. The original app sends a `0xF5` BLE command telling the Aumeo hardware to generate the tone — but on many units/firmware versions this produces silence. Patched to:
- Intercept outgoing `0xF5` tone commands in `writeCommand()`
- Parse the frequency index, volume, and ear-side bytes
- Generate a phase-correct sine wave locally via `android.media.AudioTrack`
- Apply a smooth fade-in/fade-out envelope to eliminate clicks
- Stop playback cleanly when a stop command (`volume = 0`) arrives

This is the single largest patch — it adds a `TonePlayer` helper and hooks the central BLE write path.

**Files:** `AumeoControlSyncService.smali`, `AumeoTestSectionActivity.smali`, `AumeoTestSectionActivity$AppHandler.smali`

### 4. 50 Hz Right-Ear Off-by-One Fix
The original code has a comparison bug when selecting the ear side for the 50 Hz test frequency. An `if-le` (≤) should be `if-lt` (<), causing the right-ear 50 Hz tone to be sent to the wrong channel.

**Files:** `AumeoTestSectionActivity$AppHandler.smali`

### 5. Profile Chart — 10 Frequency Bands
The results chart was hard-coded to display 8 frequency bands. The Aumeo actually tests 10 bands (50 Hz–16 kHz). Patched the chart renderer to show all 10.

**Files:** `ProfileChartView.smali`

### 6. VerifyError Fixes
Several classes triggered `java.lang.VerifyError` on modern ART runtimes due to register-type conflicts in exception handlers and missing move-result instructions. Each was fixed at the smali level.

**Files:** Various inner-class smali files in `AumeoTestSectionActivity$*.smali`

---

## Repository Structure

```
├── AndroidManifest.xml          # Patched manifest (BLE permissions added)
├── apktool.yml                  # apktool build metadata
├── smali/                       # Full decompiled Dalvik bytecode
│   └── com/acecommgroup/aumeocsrcompanionapp/
│       ├── AumeoControlSyncService.smali    # BLE comms + tone intercept
│       ├── AumeoTestSectionActivity*.smali  # Hearing test UI + handlers
│       ├── AumeoDeviceFinderActivity.smali  # BLE scan + permissions
│       └── ...
├── res/                         # Android resources (layouts, drawables, etc.)
├── original/                    # Original unmodified metadata
└── README.md
```

## Building

1. **Reassemble** with [apktool](https://apktool.org/):
   ```bash
   apktool b /path/to/this/repo -o aumeo_patched.apk
   ```

2. **Align:**
   ```bash
   zipalign -v 4 aumeo_patched.apk aumeo_aligned.apk
   ```

3. **Sign** (debug key or your own):
   ```bash
   apksigner sign --ks ~/.android/debug.keystore --ks-pass pass:android aumeo_aligned.apk
   ```

4. **Install:**
   ```bash
   adb install aumeo_aligned.apk
   ```

## Aumeo BLE Protocol Notes

| Command | Direction | Description |
|---------|-----------|-------------|
| `0xF5`  | App → Device | Play tone: `[freq_index, volume, ear_side]` |
| `0xF6`  | App → Device | Stop tone |
| `0xF3`  | App → Device | Write profile EQ data |
| `0xF1`  | Device → App | Battery level notification |

Frequency indices map to: 50, 100, 200, 500, 1k, 2k, 4k, 8k, 12k, 16k Hz.

## Credits & Legal

- **Original app:** © Acecomm Group Ltd / Moshi Audio — all original assets and code remain their property.
- **Patches:** Reverse-engineered and applied for personal/archival use under fair-use principles to restore functionality of purchased hardware rendered inoperable by server shutdown.
- **No affiliation** with ULTRASONE, Acecomm Group, or Moshi Audio.

## License

Patches are provided as-is for educational and personal use. The original app code and assets are proprietary. This repository exists solely to preserve functionality of orphaned hardware.
