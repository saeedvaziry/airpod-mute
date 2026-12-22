# AirPod Mute

Press the AirPods stem to mute or unmute the Mac's microphones for every app.

## Build and run

```sh
./build.sh
open "build/AirPod Mute.app"
```

Needs macOS 14 or later and an administrator account, because only administrators can read the system log. Microphone permission is needed only to hide the macOS banner.

## How it works

- macOS offers each press to the app that is using the mic. If that app has no mute support, macOS logs an error and drops the press.
- While any app uses the mic, this app follows the system log for that error. Each one toggles the mute.
- Muting turns on the hardware mute of every input device. Devices with no mute switch get their input volume set to zero.
- Quitting unmutes. After a crash while muted, the next launch unmutes.
- When two apps record at the same time, macOS gives the press to neither, and shows no banner. So this app also opens the mic during calls, and ignores the audio. Turn this off with **Hide macOS Mic Banner** in the menu.

## Limits

- The button works only while an app is using the mic. At other times a press is play/pause.
- macOS still plays its "failed" sound.
- With **Hide macOS Mic Banner** on, an app that supports the button itself does not get the press. This app mutes all mics instead. With it off, macOS mutes only that app.
- It depends on the text of a macOS log message (`PressWatcher.message`). A macOS update can change it.
- An iPhone used as a microphone has no mute control, so it cannot be muted.

## Hidden menu bar icon

Open the app again to bring the icon back.

## Logs

```sh
log stream --predicate 'subsystem == "local.airpodmute"'
```
