#!/usr/bin/env bash
# Full gate: toolchain, Venule app check, tests, Android APK build and APK verification.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
step() { printf '\n== %s\n' "$*"; }

step "toolchain"
bash scripts/check-toolchain.sh
step "app check"
bash scripts/venule check
step "tests"
bash scripts/venule test
step "Android APK"
bash scripts/build-android.sh
bash scripts/check-android-apk.sh
echo
echo "ok: verify-all"
