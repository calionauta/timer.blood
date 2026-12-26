#!/usr/bin/env bash
# Verifies the JDK, Android SDK/build-tools/platform and NDK clang that
# scripts/setup-android-sdk.sh installs. Exits non-zero listing every missing piece.
set -euo pipefail
cd "$(dirname "$0")/.."

if [ ! -f scripts/android-env.sh ]; then
    echo "check-android-sdk: scripts/android-env.sh missing — run scripts/setup-android-sdk.sh" >&2
    exit 1
fi
# shellcheck source=/dev/null
. scripts/android-env.sh

failed=0
fail() { echo "check-android-sdk: $*" >&2; failed=1; }

# need <tool> <args...>: tool on PATH and exits 0 when run.
need() {
    local tool=$1; shift
    if ! command -v "$tool" >/dev/null 2>&1; then
        fail "$tool not found on PATH — run scripts/setup-android-sdk.sh"
        return
    fi
    local out
    if ! out=$("$tool" "$@" 2>&1); then
        fail "$tool failed to run: $out"
        return
    fi
    echo "ok: $tool — $(printf '%s\n' "$out" | head -1)"
}

need javac -version
need keytool -help
need zip -v
need aapt2 version
need apksigner --version
need d8 --version

# zipalign exits 2 after printing its usage; running it at all proves the binary works.
if ! command -v zipalign >/dev/null 2>&1; then
    fail "zipalign not found on PATH — run scripts/setup-android-sdk.sh"
else
    out=$(zipalign 2>&1 || true)
    case "$out" in
        *"Usage: zipalign"*) echo "ok: zipalign" ;;
        *) fail "zipalign failed to run: $out" ;;
    esac
fi

# NDK clang for aarch64, API 28.
if ! command -v aarch64-linux-android28-clang >/dev/null 2>&1; then
    fail "aarch64-linux-android28-clang not found on PATH (ANDROID_NDK_HOME=$ANDROID_NDK_HOME)"
else
    if out=$(aarch64-linux-android28-clang --version 2>&1); then
        case "$out" in
            *"Target: aarch64-unknown-linux-android28"*) echo "ok: aarch64-linux-android28-clang — $(printf '%s\n' "$out" | head -1)" ;;
            *) fail "aarch64-linux-android28-clang has unexpected target: $out" ;;
        esac
    else
        fail "aarch64-linux-android28-clang failed to run: $out"
    fi
fi

android_jar="$ANDROID_HOME/platforms/android-36/android.jar"
if [ ! -s "$android_jar" ]; then
    fail "missing $android_jar — run scripts/setup-android-sdk.sh"
else
    echo "ok: $android_jar"
fi

if [ "$failed" -ne 0 ]; then
    echo "check-android-sdk: FAILED (see messages above)" >&2
    exit 1
fi
echo "check-android-sdk: ok — Android SDK ready for APK builds"
