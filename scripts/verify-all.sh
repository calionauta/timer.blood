#!/usr/bin/env bash
# One-shot verification gate for the Linux dev host: toolchain, workspace check, lint, tests,
# macOS bundle static check and the Android APK (rebuilt when missing or older than its sources).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

step() { printf '\n== %s\n' "$*"; }
fail() { echo "FAIL: $*" >&2; exit 1; }

step "toolchain"
bash scripts/check-toolchain.sh || fail "toolchain check failed"

step "workspace check"
sh scripts/blood check || fail "blood check failed"

step "lint"
sh scripts/blood lint || fail "blood lint failed"

step "tests"
sh scripts/blood test || fail "blood tests failed"

step "macOS bundle (static)"
bash scripts/check-macos-bundle.sh || fail "macOS bundle check failed"

step "Android APK"
APK="dist/timer-blood.apk"
if [ ! -f "$APK" ] || [ -n "$(find android core sound shell platform scripts/build-android.sh -newer "$APK" -print -quit)" ]; then
    echo "APK missing or older than its sources: building"
    bash scripts/build-android.sh || fail "Android build failed"
fi
bash scripts/check-android-apk.sh || fail "APK check failed"

echo "ok: verify-all"
