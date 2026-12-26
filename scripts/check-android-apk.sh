#!/usr/bin/env bash
# Verify the built Android APK: signature, contents, package and launchable activity.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
if [ -f scripts/android-env.sh ]; then
    # shellcheck source=/dev/null
    . scripts/android-env.sh
fi
APK="${1:-$ROOT/dist/timer-blood.apk}"
fail() { echo "FAIL: $*" >&2; exit 1; }
[ -s "$APK" ] || fail "missing $APK (run scripts/build-android.sh)"
BT="$(ls -d "$ANDROID_HOME"/build-tools/* | sort -V | tail -1)"
"$BT/apksigner" verify --min-sdk-version 28 "$APK" || fail "apksigner verify failed"
LIST="$(unzip -l "$APK")"
for entry in lib/arm64-v8a/libvenule_timer_blood.so classes.dex AndroidManifest.xml; do
    echo "$LIST" | grep -q " $entry\$" || fail "APK missing $entry"
done
if echo "$LIST" | grep -E ' lib/(armeabi|x86)' >/dev/null; then
    fail "APK contains non-arm64-v8a native libraries"
fi
BADGING="$("$BT/aapt2" dump badging "$APK")"
echo "$BADGING" | grep -q "^package: name='app.calionauta.timerblood'" || fail "wrong package name"
echo "$BADGING" | grep -q "^application-label:'Timer Blood'" || fail "wrong application label"
echo "$BADGING" | grep -q "^launchable-activity: name='dev.venule.VenuleActivity'" || fail "missing launchable VenuleActivity"
echo "$BADGING" | grep -q "^minSdkVersion:'28'" || fail "min SDK is not 28"
echo "ok: $APK verified"
