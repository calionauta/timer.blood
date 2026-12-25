#!/usr/bin/env bash
# Build the macOS bundle dist/TimerBlood.app (desktop entry `desktop.main`).
# Runs on a Mac with Xcode Command Line Tools 16.3+ (macOS 15 SDK). See docs/build-macos.md.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BLOOD="$ROOT/scripts/blood"

if [ "$(uname -s)" != "Darwin" ]; then
    echo "build-macos.sh must run on macOS (Darwin); this host is $(uname -s)" >&2
    exit 1
fi

VERSION="${VERSION:-0.1.0}"
DIST="$ROOT/dist"
APP="$DIST/TimerBlood.app"

rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$DIST"

# Lock the workspace dependencies and build the desktop entry as a release executable.
(cd "$ROOT" && sh "$BLOOD" pkg lock)
(cd "$ROOT" && sh "$BLOOD" build --release desktop.main -o "$APP/Contents/MacOS/TimerBlood")

# Info.plist from the template (version placeholders substituted).
sed -e "s/__SHORT_VERSION__/${VERSION}/g" -e "s/__BUILD_VERSION__/${VERSION}/g" \
    "$ROOT/desktop/Info.plist" > "$APP/Contents/Info.plist"

# Ad-hoc signature so the local bundle launches without a Developer ID.
codesign --force --sign - --timestamp=none "$APP"
codesign --verify --strict --verbose=1 "$APP"

echo "ok: built $APP"
