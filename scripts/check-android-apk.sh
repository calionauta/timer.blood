#!/usr/bin/env bash
# Verify the built Android APK: signature, contents, badging and exported ABI symbols.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
. "$ROOT/scripts/android-env.sh"

APK="$ROOT/dist/timer-blood.apk"
fail() { echo "FAIL: $*" >&2; exit 1; }
[ -f "$APK" ] || fail "missing $APK (run scripts/build-android.sh)"

BT="$(ls -d "$ANDROID_HOME"/build-tools/* | sort -V | tail -1)"
NDK_BIN="$ANDROID_NDK_HOME/toolchains/llvm/prebuilt/linux-x86_64/bin"

"$BT/apksigner" verify --min-sdk-version 28 "$APK" || fail "apksigner verify failed"

LIST="$(unzip -l "$APK")"
for entry in lib/arm64-v8a/libapp.so classes.dex AndroidManifest.xml; do
    echo "$LIST" | grep -q " $entry$" || fail "APK missing $entry"
done
if echo "$LIST" | grep -E ' lib/(armeabi|x86)' >/dev/null; then
    fail "APK contains non-arm64-v8a native libraries"
fi

BADGING="$("$BT/aapt2" dump badging "$APK")"
echo "$BADGING" | grep -q "^package: name='app.calionauta.timerblood'" || fail "wrong package name"
echo "$BADGING" | grep -q "^launchable-activity: name='android.app.NativeActivity'" || fail "missing launchable NativeActivity"
echo "$BADGING" | grep -q "^sdkVersion:'28'" || fail "min SDK is not 28"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
unzip -q "$APK" lib/arm64-v8a/libapp.so -d "$TMP"
SYMS="$("$NDK_BIN/llvm-nm" -D --defined-only "$TMP/lib/arm64-v8a/libapp.so")"
for sym in blood_android_open blood_android_close blood_android_event blood_android_snapshot; do
    echo "$SYMS" | grep -q " $sym$" || fail "libapp.so missing symbol $sym"
done
echo "$SYMS" | grep -q " ANativeActivity_onCreate$" || fail "libapp.so missing ANativeActivity_onCreate"

echo "ok: $APK verified"
