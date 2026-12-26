#!/usr/bin/env bash
# Verifies the pinned Venule/Blood toolchain and the Android SDK/NDK/Java prerequisites.
set -euo pipefail
cd "$(dirname "$0")/.."
if [ -f scripts/android-env.sh ]; then
    # shellcheck source=/dev/null
    . scripts/android-env.sh
fi
out="$(bash scripts/venule doctor 2>&1 || true)"
echo "$out"
bad="$(printf '%s\n' "$out" | grep '^- ' | grep -v ' xcode ' || true)"
if [ -n "$bad" ]; then
    echo "check-toolchain: missing prerequisite:" >&2
    echo "$bad" >&2
    exit 1
fi
