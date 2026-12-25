# Agent instructions

Plan and track work on the Kanvas board; follow .agents/skills/kanvas/SKILL.md.

## Commands

All Blood commands go through `scripts/blood` (wraps the pinned compiler at `$HOME/.blood/bin`).

| Task | Command |
|---|---|
| Workspace check | `sh scripts/blood check` |
| Lint | `sh scripts/blood lint` |
| Tests (all / filter) | `sh scripts/blood test` · `sh scripts/blood test -k "<substring>"` |
| Full gate | `bash scripts/verify-all.sh` |
| Toolchain + headless smoke | `bash scripts/check-toolchain.sh` |
| Android SDK setup / check | `bash scripts/setup-android-sdk.sh` · `bash scripts/check-android-sdk.sh` |
| Android APK build / verify | `bash scripts/build-android.sh` · `bash scripts/check-android-apk.sh` |
| macOS handoff static check | `bash scripts/check-macos-bundle.sh` |

## Package layout

`workspace.blood` members; deps pinned in `package.lock` (Blood 0.0.23 / `pkg/ui` tag `v0.0.23`).

- `core/` — pure session logic, models, cue planner, validation, persistence codecs (no host caps).
- `sound/` — synthesized cues and ambient bed on `audio`.
- `platform/` — atomic local store (`std.sys.Fs`), snapshot staleness, sound-sink interfaces/feeder.
- `shell/` — shared UI on `pkg/ui` for both platforms: home, editors, players, settings, copy (pt-BR).
- `android/` — entry (`blood_android_*` + NativeActivity ABI), JNI `AudioTrack` sink, bundled
  `pkg/ui/android` C/Java sources, `AndroidManifest.xml` + `res/`.
- `desktop/` — entry over `ui.app`, `AVAudioPlayer` sink, IOKit keep-awake, `host/macos_window.m`,
  `Info.plist` template.

## Verification gates

- `bash scripts/verify-all.sh` must exit 0: toolchain check, check, lint, test, macOS bundle static
  check, Android build (when `dist/timer-blood.apk` is missing or older than its sources) + APK check.
- `sh scripts/blood lint` exits 0 with advice lines; warnings (e.g. `unwired_export`) fail.
- Never weaken checks to pass: fix the code, and never add allow lists to `blood-lint.json`.

## Platform build notes

- Linux dev host cannot run the app: no Linux entry, and macOS bundle build needs a Mac
  (`docs/build-macos.md`). Android APK builds here; on-device and audio checks are manual
  (`docs/dev-setup.md`). Setup/toolchain details: `docs/dev-setup.md`; user docs (pt-BR):
  `docs/user-guide.md`.
- `pkg/jni` and `pkg/objc` are refused as external deps under Blood 0.0.23 (`std.Unsafe`); their
  subsets live locally in `android/jni.blood` and `desktop/objc_ffi.blood`. Do not re-add them.
- `dist/`, `build/`, `.blood/` are gitignored build outputs.
