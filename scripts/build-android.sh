#!/usr/bin/env bash
# Build the Android APK for timer.blood (arm64-v8a) into dist/timer-blood.apk.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
. "$ROOT/scripts/android-env.sh"

BUILD="$ROOT/build/android"
rm -rf "$BUILD"
mkdir -p "$BUILD/lib/arm64-v8a" "$BUILD/classes" "$BUILD/dex" "$ROOT/dist"

BT="$(ls -d "$ANDROID_HOME"/build-tools/* | sort -V | tail -1)"
AJAR="$(ls -d "$ANDROID_HOME"/platforms/android-* | sort -V | tail -1)/android.jar"

# Blood cdylib with the NativeActivity C host and Vulkan renderer.
(cd "$ROOT/android" && sh "$ROOT/scripts/blood" build \
    --target android-arm64 --emit cdylib --release \
    -o "$BUILD/lib/arm64-v8a/libapp.so")

# Java BloodView/BloodEditor/BloodAccessibility glue -> classes.dex.
javac -source 1.8 -target 1.8 -classpath "$AJAR" -d "$BUILD/classes" \
    $(find "$ROOT/android/java" -name '*.java')
"$BT/d8" --min-api 28 --lib "$AJAR" --output "$BUILD/dex" \
    $(find "$BUILD/classes" -name '*.class')

# Resources, manifest, then native library and dex.
"$BT/aapt2" compile --dir "$ROOT/android/res" -o "$BUILD/res.zip"
"$BT/aapt2" link -I "$AJAR" --manifest "$ROOT/android/AndroidManifest.xml" \
    -o "$BUILD/unsigned.apk" "$BUILD/res.zip"
(cd "$BUILD" && zip -q unsigned.apk lib/arm64-v8a/libapp.so)
(cd "$BUILD/dex" && zip -q "$BUILD/unsigned.apk" classes*.dex)

"$BT/zipalign" -f -p 4 "$BUILD/unsigned.apk" "$BUILD/aligned.apk"

KS="$BUILD/debug.keystore"
if [ ! -f "$KS" ]; then
    keytool -genkeypair -keystore "$KS" -storepass android -alias androiddebugkey \
        -keypass android -dname "CN=Android Debug,O=Android,C=US" \
        -keyalg RSA -keysize 2048 -validity 10000 >/dev/null 2>&1
fi
"$BT/apksigner" sign --ks "$KS" --ks-key-alias androiddebugkey \
    --ks-pass pass:android --key-pass pass:android \
    --out "$ROOT/dist/timer-blood.apk" "$BUILD/aligned.apk"

echo "ok: built $ROOT/dist/timer-blood.apk"
