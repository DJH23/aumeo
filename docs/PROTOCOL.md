# Aumeo control protocol

How to talk to an Aumeo V.1. Points confirmed on a real device say so. The rest comes from reading
the maker's AumeoHub app and firmware files, and is not confirmed. Aumeo EQ implements it in
`android/app/src/main/kotlin/io/github/djh23/aumeo/Protocol.kt` and `AumeoClient.kt`.

Do not guess at other commands: some devices can be damaged that way. Test with headphones off your ears.

## Link

- Bluetooth Classic serial port (SPP, UUID `00001101-0000-1000-8000-00805F9B34FB`). It is not
  Bluetooth LE. The radio is a Bluegiga WT32i, Bluetooth 3.0, according to the FCC test report
  and internal photos (FCC ID 2AIUP-AUMEO-V1).
- The link opens on RFCOMM channel 1 (confirmed on a device, from Windows).
- The device sends nothing by itself when you turn or press the dial, tap the power button or
  plug in the charger (confirmed, 10 minutes of listening).
- A quick tap of the power button shows the effect: solid lights mean on, flashing white and red
  mean off. The number of lights appears to be the battery level.

## Commands

**Never send `FWU` in normal use. In the firmware files it erases the bootloader, which would
probably break the device for good.**

Read from the AumeoHub 1.1.2 Android app (`com.acecommgroup.aumeohub.app`) and the maker's
firmware files. Confirmed on an Aumeo V.1: it answered `IFU=N`, `VER=59` and `BAT=69`, each within half a second. Storing a
profile this way works too: a test profile that cut the left ear was heard at once, with no
restart. All 34 commands were answered `OK` in about 7 seconds. It sends text:

- Each command is `TEXT:SUM` and CR LF, where `SUM` is the sum of the character codes of `TEXT`,
  in decimal. For example `VER:237`.
- The device answers `ANSWER:SUM`, with the `SUM` of the command it is answering. The app waits
  about 4 seconds for that before it tries again.
- On connecting, the app asks `IFU` (in firmware update mode? `IFU=N` or `IFU=Y`), `VER` and `BAT`.
- `PRO` asks for the number of the stored profile (confirmed on a device, though the app itself
  never gets as far as asking). AumeoHub appears to use the creation time in
  milliseconds. The device keeps the end of the `FE` line too, so it answers `PRO=20261222:572`.
- To store a profile it sends `BEGIN`, `FB`, 15 filters for the left ear, 15 for the right,
  `FE <profile number>` and `END`, waiting for an answer to each.
- A filter is `FIL <l or r> <gain in dB, 2 decimals> <frequency in Hz> <Q letter>`. The letters are
  `a` = 1.41, `b` = 0.8, `c` = 2 and `d` = 4. A bug means the app sends `a` when it wants `b`, so
  `b` is untested. The device works out the coefficients itself.
  Negative gains work.
- The hearing test uses these between `BEGIN` and `END`. `PLAY` and `STOP` work on the device tested.
  `FACTOR` has not been tried:
  - `PLAY <l or r> <tone> <level> <min> <max>` starts a tone. Tones 0 to 9 are 50, 125, 250, 500,
    1000, 2000, 4000, 8000, 12500 and 16000 Hz.
  - `FACTOR <level>` changes its level. 0.01 is meant to be 1 dB. **The app starts the first tone in
    each ear at the maximum.** Start low instead.
  - `STOP` ends the tone. The device may send `VC <level>` if its dial is turned during a tone.
- AumeoHub turns a hearing test into filters by subtracting the lowest level of both ears and halving
  the rest, with no limit on boost. A search found profiles
  that reach +40 dB.
- **Do not use AumeoHub's firmware menu.** It sends whatever it downloads, even if the download was
  cut short, without checking it.
- `FWU`, `FWD`, `UCD` and `UGD` belong to firmware updates and resets. Do not send them.

## What the firmware shows

The maker's server had three firmware files on 2026-12-22: two of version 59 and one of version 58.
These points come from reading them. They are not confirmed on a device unless they say so, and
the device tested may have a different build of version 59.

- **Never repeat a `FIL` command, and send exactly 15 for each ear.** Each one fills the next slot, with
  no limit, so extra ones overwrite other memory. If one is not answered, start again from `FB`.
- `FB` does not clear the old filters. Gains and frequencies are not checked. Stay within 24 dB and
  below 24 kHz, and use only the four Q letters.
- `FE` saves the profile, about a second after it answers. There is one slot, and flash memory
  wears out, so save only when asked to. `FB`, 30 `FIL` and `END` without `FE` should apply filters
  without saving them.
- `PRO` also reloads the saved profile, dropping filters that were not saved.
- Stored filters cannot be read back.
- `AOF` asks whether the effect is on: `AOF=1` or `AOF=0`. No text command switches it.
- Test tones: `BEGIN` mutes music, then `PLAY <l|r> <tone> <level> <min> <max>` plays until `STOP`,
  and `END` goes back to music. Tones 1 to 8 are 125, 250, 500, 1k, 2k, 4k, 8k and 12.5k Hz.
  - These are the only tones. All three firmware files have 0 Hz, so silence, in the places AumeoHub
    uses for 50 Hz (tone 0) and 16 kHz (tone 9).
  - Each number must be exactly 8 characters, such as `0.273300`, because the device reads it from a
    fixed place.
  - A level of `x` is `-100 * (1 - x)` dB. It is not limited, so 1 is the loudest possible tone.
  - Turning the dial changes the level between `min` and `max`, and the device sends `VC <level>`.
  - The headphone amplifier is set to a fixed volume.
  - AumeoHub adds a correction for each tone: 0.2429, 0.1627, 0.1872, 0.1733, 0.1649, 0.0434, 0.1611
    and 0.3096.
- Bluetooth music always plays at 44.1 kHz, both after switching on and after `END`. There is no check of the rate
  the phone really uses. A phone sending 48 kHz sounds slow, with
  brief speed-ups. On the device tested, setting the phone to 44.1 kHz fixed this, until the
  Aumeo disconnected. The phone goes back to 48 kHz each time it reconnects. Aumeo EQ sets it again
  at each connection, which works on the phone tested.
- The filters assume 48 kHz, which is right by cable. For Bluetooth music they would land about 8% low,
  so send each frequency multiplied by 48000 / 44100.
- The device repeats the checksum but does not check it.
- With a cable plugged in, some questions may go unanswered.
- Two single-byte commands, sent as 10 bytes padded with zeros, turn the effect on (`F2`) and off (`F3`).
  They changed the lights on the device tested, but are not in any of these files. This is not
  explained. Do not mix them with text commands in one connection: the leftover bytes would spoil the
  next text command.

## Tools

```
python tools/aumeo_hub_query.py       # ask the device three questions, read-only (Windows)
python tools/aumeo_listen.py          # log what the device sends (Windows)
python tools/make_headphones.py       # remake the app's headphone list from AutoEq (internet)
python tools/tests/test_hub_query.py  # check the questions, without a device
```
