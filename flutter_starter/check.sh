#!/usr/bin/env bash
# Pub get + codegen + format check + static analysis + every test suite. Stops at the first failure.
set -euo pipefail
cd "$(dirname "$0")"

step() { printf '\n=== %s\n' "$1"; }

step 'pub get';  flutter pub get
step 'codegen';  ./tool/gen.sh
step 'format';   dart format --output=none --set-exit-if-changed apps packages
step 'analyze';  flutter analyze --no-pub
step 'test all'; ./tool/test.sh

printf '\nAll checks passed.\n'
