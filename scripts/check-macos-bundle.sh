#!/usr/bin/env bash
# Verifies the macOS desktop handoff on the Linux dev host: workspace check, desktop entry
# facts, build script syntax, Info.plist template keys and build docs.
# Building/running the bundle itself requires a Mac (see docs/build-macos.md).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

fail() { echo "FAIL: $*" >&2; exit 1; }

for f in \
    desktop/package.blood \
    desktop/desktop.blood \
    desktop/audio_sink.blood \
    desktop/audio_pcm.blood \
    desktop/objc_ffi.blood \
    desktop/power.blood \
    desktop/host/macos_window.m \
    desktop/Info.plist
do
    [ -f "$f" ] || fail "missing $f"
done

# 1. Whole workspace type/check pass (covers the desktop package on the Linux host).
sh scripts/blood check || fail "sh scripts/blood check failed"

# 2. Desktop PCM16/WAV encoding checks (pure, no audio device).
sh scripts/blood test -k "desktop audio" || fail "desktop audio tests failed"

# 3. Build script syntax.
bash -n scripts/build-macos.sh || fail "scripts/build-macos.sh has a syntax error"

# 4. Info.plist template is valid plist with the required bundle keys.
python3 - "$ROOT/desktop/Info.plist" <<'PY' || fail "Info.plist template check failed"
import plistlib, sys

with open(sys.argv[1], "rb") as fh:
    info = plistlib.load(fh)

assert info.get("CFBundleName") == "Timer Blood", info.get("CFBundleName")
assert info.get("CFBundleExecutable") == "TimerBlood", info.get("CFBundleExecutable")
assert info.get("CFBundleIdentifier") == "app.calionauta.timerblood", info.get("CFBundleIdentifier")
assert info.get("CFBundlePackageType") == "APPL", info.get("CFBundlePackageType")
assert info.get("LSMinimumSystemVersion") == "15.0", info.get("LSMinimumSystemVersion")
assert info.get("NSHighResolutionCapable") is True, info.get("NSHighResolutionCapable")
assert isinstance(info.get("CFBundleShortVersionString"), str) and info["CFBundleShortVersionString"]
assert isinstance(info.get("CFBundleVersion"), str) and info["CFBundleVersion"]
PY

# 5. Desktop entry facts the card requires (an accidental removal fails the check).
grep -q 'ui\.app\.run' desktop/desktop.blood || fail "desktop entry does not call ui.app.run"
grep -q 'shell\.app_start' desktop/desktop.blood || fail "desktop entry does not start the shell app"
grep -q 'shell\.app_view' desktop/desktop.blood || fail "desktop entry does not reuse shell.app_view"
grep -q 'shell\.app_update' desktop/desktop.blood || fail "desktop entry does not reuse shell.app_update"
grep -q 'Library.*Application Support/timer-blood' desktop/desktop.blood || fail "app data dir ~/Library/Application Support/timer-blood missing"
grep -q 'timer_blood_macos_apply_min_size' desktop/host/macos_window.m || fail "min window size shim missing"
grep -q 'IOPMAssertionCreateWithName' desktop/power.blood || fail "keep-awake assertion missing"
grep -q 'AVAudioPlayer' desktop/audio_sink.blood desktop/objc_ffi.blood || fail "AVAudioPlayer sink missing"
grep -q 'build --release desktop\.main' scripts/build-macos.sh || fail "build script does not build the desktop entry"
grep -q 'codesign' scripts/build-macos.sh || fail "build script does not ad-hoc sign the bundle"

# 6. Build docs exist and carry build + manual test steps + the Linux host limitation.
DOC="docs/build-macos.md"
[ -f "$DOC" ] || fail "missing $DOC"
grep -q 'scripts/build-macos.sh' "$DOC" || fail "$DOC has no build steps"
grep -qi 'manual test' "$DOC" || fail "$DOC has no manual test steps"
grep -qi 'linux' "$DOC" || fail "$DOC does not record that this Linux host cannot compile/run the app"

echo "ok: macos bundle check"
