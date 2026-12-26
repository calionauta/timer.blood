#!/usr/bin/env bash
# Build the Android debug APK into dist/timer-blood.apk.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
if [ -f scripts/android-env.sh ]; then
    # shellcheck source=/dev/null
    . scripts/android-env.sh
fi
rm -rf dist
mkdir -p dist
bash scripts/venule build android --format apk --out dist
cp dist/venule_timer_blood-debug.apk dist/timer-blood.apk
echo "ok: built $ROOT/dist/timer-blood.apk"
