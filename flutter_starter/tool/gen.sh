#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

for pubspec in apps/*/pubspec.yaml packages/*/pubspec.yaml packages/features/*/pubspec.yaml; do
  [ -f "$pubspec" ] || continue
  grep -q "build_runner" "$pubspec" || continue
  dir=$(dirname "$pubspec")
  echo "▶ build_runner: $dir"
  (cd "$dir" && dart run build_runner build --delete-conflicting-outputs)
done
