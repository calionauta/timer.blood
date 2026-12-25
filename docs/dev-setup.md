# Dev setup

Pinned toolchain for this workspace: **Blood 0.0.23** (prebuilt Linux x86_64 build from
<https://github.com/anomalyco/blood>) and **clang-19** (Ubuntu 24.04: `19.1.1-1ubuntu1~24.04.2`).

Tested on Ubuntu 24.04 x86_64, headless (no display server, no Vulkan/wgpu, no Wayland/XCB dev headers).

## Host packages

```sh
sudo apt-get update
sudo apt-get install -y clang-19
```

`clang-19` is the C compiler Blood drives to build `pkg/ui`'s C host sources. Nothing else is
needed for the headless smoke test — `pkg/ui` guards its Linux window/GPU sources with
`__has_include`, so no Vulkan/wgpu and no Wayland/XCB/xkbcommon/FreeType/HarfBuzz/Fontconfig
`-dev` packages are required. (A *real* Linux window would need all of those; macOS desktop builds
are not built on this host.)

## Blood compiler (into `$HOME/.blood`)

```sh
curl -fsSLO https://github.com/anomalyco/blood/raw/HEAD/tools/install/install.sh
sh install.sh --version 0.0.23
```

The installer verifies the SHA-256 of `blood-0.0.23-linux-x86_64.tar.gz` against the release's
`SHA256SUMS.txt` and lays out:

```text
~/.blood/default -> toolchains/v0.0.23
~/.blood/bin/blood
~/.blood/bin/blood-dev
~/.blood/toolchains/v0.0.23/{blood, std-store/}
```

No `PATH` export is needed: `scripts/blood` runs `$HOME/.blood/bin/blood` when present and falls
back to `blood` on `PATH`:

```sh
scripts/blood --version    # blood 0.0.23 (#304e45c1, store vintage #ce5d0f30)
```

## Verify the toolchain

```sh
bash scripts/check-toolchain.sh
```

It fails if `blood` or `clang-19` is missing, prints both versions, then runs the headless UI
smoke test (`blood test -k smoke`) in `shell/smoke_tests.blood`:

```blood
test "smoke: headless ui renders text" {
    let sh = ui.Window.headless(ui.tokens.Theme.Dark)
    let w = ui.Scene.open<Msg>(64, 320.0, 160.0)
    ...
}
```

The test drives `ui.Window.headless` with `ui.OutlineText` — no display, no window is ever opened —
and asserts that a frame was produced, the text node got a non-empty layout rect, and the
framebuffer holds paint runs. Passing it proves `pkg/ui` (including its C sources) compiles and
runs its headless path on this host.

## Android SDK, NDK and JDK

What a scripted APK build needs on this Linux host (no emulator, no device):

| Piece | Version | Location |
|---|---|---|
| JDK 17 (`openjdk-17-jdk-headless`) | `17.0.21.1` (Ubuntu package) | `/usr/lib/jvm/java-17-openjdk-amd64` (`JAVA_HOME`) |
| `zip` / `unzip` | Ubuntu packages | `/usr/bin` |
| Android cmdline-tools | `19.0` (zip build `13114758`, dir `latest`) | `$HOME/services/android-sdk/cmdline-tools/latest` |
| platform-tools | `37.0.3` | `$HOME/services/android-sdk/platform-tools` |
| SDK platform | `platforms;android-34` | `$HOME/services/android-sdk/platforms/android-34` (`android.jar`) |
| build-tools | `34.0.0` (`aapt2`, `zipalign`, `apksigner`, `d8`) | `$HOME/services/android-sdk/build-tools/34.0.0` |
| NDK | `28.2.13676358` | `$HOME/services/android-sdk/ndk/28.2.13676358` (`ANDROID_NDK_HOME`) |

Provision (idempotent — re-running skips what is already there):

```sh
bash scripts/setup-android-sdk.sh
```

It installs JDK 17, `zip` and `unzip` with apt, downloads the pinned cmdline-tools zip into
`$ANDROID_HOME` (default `$HOME/services/android-sdk`), accepts the SDK licenses with
`sdkmanager --licenses`, installs the packages above and rewrites `scripts/android-env.sh`.

`scripts/android-env.sh` is sourceable and exports `ANDROID_HOME`, `ANDROID_NDK_HOME`,
`JAVA_HOME` and a `PATH` with the JDK, cmdline-tools, platform-tools, build-tools 34.0.0 and the
NDK LLVM bin dir (that is where `aarch64-linux-android28-clang` lives):

```sh
. scripts/android-env.sh
```

Verify:

```sh
bash scripts/check-android-sdk.sh
```

It sources `scripts/android-env.sh`, then checks `javac`, `keytool`, `zip`, `aapt2`, `zipalign`,
`apksigner`, `d8`, `platforms/android-34/android.jar` and `aarch64-linux-android28-clang`
(`--version` must report `Target: aarch64-unknown-linux-android28`) exist and run. Every missing
piece is printed with the command to run; it exits non-zero. The acceptance command for this setup
is `bash scripts/setup-android-sdk.sh && bash scripts/check-android-sdk.sh`.

## Workspace

`workspace.blood` members:

| Member | package.blood | Deps |
|---|---|---|
| `core` | `caps: []` | — (pure session logic) |
| `sound` | `caps: [.Fs]` | `audio` (`.Blood`, `caps: [.Fs]`) |
| `platform` | `caps: [.Fs]`, `test_caps: [.Env]` | `core`, `sound` (`.Fs`) — atomic local store and sound-sink interfaces |
| `shell` | `caps: [.Fs]` | `ui` (`.Blood`, `allow_ffi: true`, `allow_callbacks: ["blood_ui_live_relayout_cb"]`), `ui.tokens`, `core`, `platform` (`.Fs`), `sound` (`.Fs`) |
| `desktop` | `entry: desktop.main`, `caps: [.Fs, .Scheduler, .Clock, .Env]`, `test_caps: [.Env]` | `core`, `shell` (`.Fs`), `platform` (`.Fs`), `sound` (`.Fs`), `ui` (`allow_ffi: true`, live relayout callback), `ui.app` (`allow_ffi: true`); local `ffi` with `@objc` AVAudioPlayer/NSData selectors, CoreFoundation/IOKit keep-awake, the window min-size C shim (`desktop/host/macos_window.m`) — see `docs/build-macos.md` |
| `android` | `entry: android`, `caps: [.Fs, .Scheduler, .Clock]`, `test_caps: [.Scheduler]` | `core`, `shell` (`.Fs`), `platform` (`.Fs`), `sound` (`.Fs`), `ui` (`allow_ffi: true`, live relayout callback), `ui.android` (`allow_ffi: true`), `ui.tokens`; local `ffi` with `@indirect` JNI calls, the four `blood_android_*` exports, and the NativeActivity host C sources |

`package.lock` is committed and pins every `.Blood` dependency to `refs/tags/v0.0.23`
(commit `f3fc22cb0beab5bef698feaf274a7d472deb61af`). Regenerate it after changing a manifest:

```sh
scripts/blood pkg lock
scripts/blood check
scripts/blood test
```

### Known limitation: `jni`

`android` does not list the std-store `jni` package: Blood 0.0.23 refuses `pkg/jni` as an external
`.Blood` dependency. Every wrapper in `pkg/jni` declares `needs { std.Unsafe }`, and the compiler
rejects `std.Unsafe` in any package that lives under `.blood/pkgs` (`54 definition(s) refused`,
`Code.ServiceWiring`, `compiler/check/provide/policy.blood:provide_unsafe_pkg_ok`). `blood check`
passes again once `jni` is out of the manifests.

The JNI subset the Android sound sink needs lives in the workspace as `android/jni.blood`: a
packaged `shareable extern service JniCall` of `@indirect` calls plus `std.Unsafe` vtable reads,
in the same style as `pkg/jni`, declared by `android` itself (`ffi: Ffi { symbols: ["@indirect", ...] }`).
`android/audio_track.blood` resolves `android.media.AudioTrack` (STREAM_MUSIC, 48 kHz mono PCM16,
MODE_STREAM, `getMinBufferSize` clamped up to a 1920-byte low-latency buffer) and
`android/audio_sink.blood` feeds it from a dedicated `blood-audio` thread. Pure logic —
f32→i16 PCM16 conversion and the feeder/playback queue — is in `audio_pcm.blood` / `audio_feed.blood`
and covered by `scripts/blood test -k android_audio`.

The Android host recipe in `pkg/ui/android/README.md` uses `ui.android` only; it does not depend on
`jni`. Add `pkg/jni` back to the manifest when the compiler allows external packages to hold
`std.Unsafe`.

### Known limitation: `objc`

`desktop` does not list the std-store `objc` package for the same reason as `jni`: Blood 0.0.23
refuses it as an external `.Blood` dependency (`7 definition(s) refused`, `std.Unsafe` helpers in
`class_builder.blood`). The handful of Objective-C selectors the macOS sound sink needs
(`AVAudioPlayer`, `NSData`) are declared locally in `desktop/objc_ffi.blood`, mirroring
`android/jni.blood`.

## Android APK build and manual device install

The Android app entry lives in `android/entry.blood` and implements the
`AndroidApp.h` ABI (`blood_android_open`, `blood_android_close`,
`blood_android_event`, `blood_android_snapshot`) over the same `shell` app and
`ui.android.Surface` used by the headless UI. `android/AndroidManifest.xml`
declares package `app.calionauta.timerblood`: a `NativeActivity` named
`android.app.NativeActivity` with `android:hasCode="false"`, portrait and
landscape enabled, `arm64-v8a` only (from the cdylib build), minimum SDK 28.
The copied `pkg/ui/android` host C sources and headers live under
`android/android/` and `android/` (per `pkg/ui/android/README.md`); Java
`BloodView`/`BloodEditor`/`BloodAccessibility` are compiled with `javac` and
packaged as `classes.dex`. Back maps to Escape inside the app and opens the
pause/stop confirmation while a session screen can close; at Home it falls
through to Android. Edge-to-edge insets (`EV_EDGES`) are decoded and applied as
window padding, and the session snapshot is saved/restored through
`core.encode_snapshot` / `core.decode_snapshot` across activity recreation.

Build and verify the APK on this host (no emulator is available here):

```sh
bash scripts/build-android.sh
bash scripts/check-android-apk.sh
```

`scripts/build-android.sh` runs `blood build --target android-arm64 --emit
cdylib --release` from `android/`, compiles the Java glue with `javac` and
`d8`, compiles resources with `aapt2`, adds `lib/arm64-v8a/libapp.so` and
`classes.dex`, aligns with `zipalign`, and signs with `apksigner` using an
auto-created debug keystore under `build/android/`. Output:
`dist/timer-blood.apk`. `scripts/check-android-apk.sh` proves the APK verifies,
contains `lib/arm64-v8a/libapp.so`, `classes.dex` and `AndroidManifest.xml`,
reports package `app.calionauta.timerblood` with launchable
`android.app.NativeActivity` and min SDK 28, and exports the four
`blood_android_*` symbols plus `ANativeActivity_onCreate`.

Manual install on a real device (not possible on this host):

1. Confirm the device is `arm64-v8a`: `adb shell getprop ro.product.cpu.abilist`
   must contain `arm64-v8a` (native or translated).
2. `adb install -r dist/timer-blood.apk` (Android 9 / API 28 or newer).
3. Launch `Timer Blood` from the launcher, run a breathing and a strength
   session, press Back during a session to see the stop confirmation, rotate the
   device, and recreate the activity (enable "Don't keep activities") to check
   snapshot/restore and edge insets.

## Manual on-device listening check (Android sound sink)

The sound path cannot be asserted from the headless host: the automated check
(`sh scripts/blood test -k android_audio && sh scripts/blood check`) proves PCM conversion,
cue coalescing, ambient looping and the silent-failure state machine, but real audio needs an
Android device. On a device with the timer app installed (APK build per the recipe above):

1. Start a breath session with sound enabled and hold the phone speaker/headphones close.
   A tick cue must play at each phase change (short tick, then the completion tone); cues must
   never overlap or stack — starting a new cue cuts the previous one off (latest cue wins).
2. During the running session the ambient bed must loop seamlessly for at least 5 minutes: no
   click, gap or pitch change at the 8 s seam (the feeder writes the loop in 10 ms chunks and wraps
   the cursor at frame 0).
3. Stop the session: the ambient bed must stop immediately (nothing left playing from the buffer).
4. Change the sound volume in settings: the next cue/ambient must be audibly louder or quieter, and
   volume 0 must be silent; 100 % must not clip or distort.
5. Toggle sound off: both cue and ambient silence at once; toggle back on and trigger a cue — it
   plays again. While disabled, transitions produce no sound.
6. Silent-failure path: if AudioTrack cannot be created (e.g. audio device unavailable / playback
   denied), the app must keep running with no crash and no sound — `adb logcat` shows no fatal
   exception from the app and the UI stays responsive.
7. `adb shell dumpsys media.audio_flinger | grep -i track` while ambient plays shows one active
   STREAM_MUSIC track for the app, about 20 ms of buffer (`getMinBufferSize` may raise it on some
   devices).

Record the device model, Android version and steps 1–6 outcome in the PR description; a pass
means every step behaved as described with no app crash.

## One-shot verification gate

```sh
bash scripts/verify-all.sh
```

Runs, in order: `scripts/check-toolchain.sh`, `sh scripts/blood check`, `sh scripts/blood lint`,
`sh scripts/blood test`, `scripts/check-macos-bundle.sh`, then the Android APK build and
`scripts/check-android-apk.sh` (the APK is rebuilt when `dist/timer-blood.apk` is missing or older
than its sources). It must exit 0 with `ok: verify-all`.

`sh scripts/blood lint` exits 0 with advice lines; warnings fail the gate. `scripts/blood check`
must print `ok: check`, and `sh scripts/blood test` runs every workspace test. Build outputs
(`dist/`, `build/`, `*.so`, …) are ignored by `.gitignore`; Blood's own cache lives in
`~/.cache/blood`.
