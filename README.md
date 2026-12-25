# Sound App

[![CI](https://github.com/halilozel1903/SoundApp/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/SoundApp/actions/workflows/ci.yml)

A small player that shows how to work with a sound file on iOS: play, pause, reset, position and volume. Written in SwiftUI with `AVAudioPlayer`.

| Stopped | Playing |
| :---: | :---: |
| <img src="docs/screenshots/stopped.png" width="220" alt="Stopped"> | <img src="docs/screenshots/playing.png" width="220" alt="Playing"> |

## How it works

- [`SoundPlayer.swift`](SoundApp/SoundPlayer.swift) owns the `AVAudioPlayer`. It uses the playback category, so you hear the sound while the phone is on silent too.
- Pause keeps the position. Reset stops the sound and sets the position back to the start, because `stop()` alone does not.
- [`PlayerView.swift`](SoundApp/PlayerView.swift) is the screen. It shows a message when the sound file is missing.

To play your own sound, add the file to the `SoundApp` folder and change its name in `PlayerView.swift`. `loop.m4a` was made for this project and you can use it freely.

## Build

Open `SoundApp.xcodeproj` in Xcode 27 and run the app on iOS 17 or later. There are no dependencies.
