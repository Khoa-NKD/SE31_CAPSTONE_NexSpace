#!/usr/bin/env bash
# Format check + static analysis + every test suite. Stops at the first failure.
set -euo pipefail
cd "$(dirname "$0")"

step() { printf '\n=== %s\n' "$1"; }

step 'pub get';      flutter pub get
step 'format';       dart format --output=none --set-exit-if-changed api_sdk shared app/lib app/test
step 'analyze';      dart analyze --fatal-infos api_sdk shared app
step 'test api_sdk'; (cd api_sdk && dart test)
step 'test shared';  (cd shared && dart test)
step 'test app';     (cd app && flutter test)

printf '\nAll checks passed.\n'
