# Building Timer Blood for macOS

The macOS desktop app is the full shared `shell` app (`desktop/desktop.blood`) rendered in a
single resizable standard window by `ui.app.run`, with:

- the macOS `SoundSink` (`desktop/audio_sink.blood`): `sound` cues/ambient rendered to PCM16 WAV
  and played by `AVAudioPlayer` through Objective-C runtime calls on a dedicated audio thread;
- app data in `~/Library/Application Support/timer-blood` (`settings.json`, `library.json`,
  `snapshot.json`) — the same store format as Android;
- an IOPMAssertion (`PreventUserIdleSystemSleep`) held while a breathing or strength session is
  running and the "keep awake" setting is on (`desktop/power.blood`);
- a minimum window content size of 380×560 pt, enforced on the AppKit window
  (`desktop/host/macos_window.m`) because `ui.app.run` hard-codes `WindowSpec.standard`;
- clean quit: closing the window / Cmd+Q returns from `ui.app.run`, stops the audio thread and
  releases the assertion (`desktop/desktop.blood` `main`).

## Host limitation (important)

**Compiling and running the app is impossible on the Linux dev host.** The `desktop` package
targets macOS (`@objc`/AppKit/CoreFoundation/IOKit FFI, AVFoundation) and is only built on a Mac
with Xcode Command Line Tools. On Linux, `desktop.main` exits with code 2 ("window could not be
opened"), so the shared `blood check` stays green here. Everything else — `blood check`, the
build script syntax, Info.plist keys, docs and the pure WAV/PCM tests — is checked on Linux by
`bash scripts/check-macos-bundle.sh`.

Also note: `pkg/objc` cannot be an external `.Blood` dependency on Blood 0.0.23 (its
`class_builder.blood` needs `std.Unsafe`, which a fetched package may never hold — the same
limitation documented for `pkg/jni` in `docs/dev-setup.md`). The few Objective-C selectors
`AVAudioPlayer`/`NSData` need are therefore declared locally in `desktop/objc_ffi.blood`.

## Requirements (Mac)

- macOS 15 (Sequoia) or newer — `LSMinimumSystemVersion` is `15.0`.
- Xcode Command Line Tools 16.3+ (`xcode-select --install`, `clang --version`).
- The Blood 0.0.23 toolchain on `PATH` (`scripts/blood` wraps it).

## Build steps

From the repository root on the Mac:

```sh
sh scripts/blood pkg lock
bash scripts/build-macos.sh
```

`scripts/build-macos.sh` runs `blood pkg lock`, builds the release binary for the desktop entry
(`blood build --release desktop.main -o dist/TimerBlood.app/Contents/MacOS/TimerBlood`), fills
`desktop/Info.plist` with the version (`VERSION=0.1.0` by default) and ad-hoc signs the bundle
(`codesign --force --sign -`). Output: `dist/TimerBlood.app`.

On the Linux host (and on the Mac, to re-check the handoff files), run:

```sh
bash scripts/check-macos-bundle.sh
```

It runs `sh scripts/blood check`, the `desktop audio` PCM/WAV tests, `bash -n` on
`scripts/build-macos.sh`, parses `desktop/Info.plist` with `python3 plistlib` asserting
`CFBundleName` = `Timer Blood`, `CFBundleExecutable` = `TimerBlood`, the bundle id
`app.calionauta.timerblood`, `LSMinimumSystemVersion` = `15.0` and `NSHighResolutionCapable`, and
checks this document has the build and manual test steps.

## Manual test steps (on the Mac)

1. Build with `bash scripts/build-macos.sh`, then launch: `open dist/TimerBlood.app`. The window
   titled "Timer Blood" opens with the home screen (breathing + strength).
2. Resize the window narrower/shorter: it refuses to shrink below 380×560 pt content; make it
   larger and confirm the layout reflows (no clipped controls). Start with `460×780`.
3. Change a setting (e.g. toggle a sound option), quit, relaunch: the setting persists in
   `~/Library/Application Support/timer-blood/settings.json` (directory + files created there).
4. Start a breathing session: cues play for phase transitions (bell/chime) and the ambient bed
   loops if enabled; change the volume in Settings and confirm the level changes. Stop the
   session: ambient stops, a cue plays.
5. Start a strength session: prepare/rest/completion cues play; confirming a set plays the cue.
   Marking reps/rest uses the same shell flow as Android.
6. Keep-awake: with a session running and keep-awake on, `pmset -g assertions` shows a
   `PreventUserIdleSystemSleep` assertion named `Timer Blood session running` owned by
   `TimerBlood`; pause/stop the session (or turn keep-awake off in Settings) and the assertion
   disappears.
7. Quit during a session with Cmd+Q (or the window close button): the app exits cleanly (no
   crash report), audio stops, and the assertion is gone from `pmset -g assertions`.
8. Graceful audio failure: temporarily launch with sound unavailable (or mute the output device)
   — the app keeps running silently with no crash.
9. Resume prompt: start a session, quit, relaunch within 24 h: the resume prompt appears and
   "Resume" restores the session (snapshot in `snapshot.json`).
