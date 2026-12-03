#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

for pubspec in apps/*/pubspec.yaml packages/*/pubspec.yaml packages/features/*/pubspec.yaml; do
  [ -f "$pubspec" ] || continue
  dir=$(dirname "$pubspec")
  [ -d "$dir/test" ] || continue
  echo "▶ flutter test: $dir"
  (cd "$dir" && flutter test --no-pub)
done
