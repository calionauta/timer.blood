#!/usr/bin/env bash
# Verifies the Blood toolchain is installed and the headless pkg/ui smoke test passes.
set -euo pipefail
cd "$(dirname "$0")/.."

if ! scripts/blood --version >/dev/null 2>&1; then
    echo "check-toolchain: blood not found in \$HOME/.blood/bin or PATH (see docs/dev-setup.md)" >&2
    exit 1
fi
if ! command -v clang-19 >/dev/null 2>&1; then
    echo "check-toolchain: clang-19 not found (apt-get install clang-19)" >&2
    exit 1
fi

scripts/blood --version
clang-19 --version | head -1
scripts/blood test -k smoke
