#!/usr/bin/env bash
# Lean 4.36.0 and the bundled Std are sufficient.
set -euo pipefail
cd "$(dirname "$0")"
build=$(mktemp -d)
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build"
lean --version
for name in Window Witness Bins Decode Scan Shift Shadow Branch Loss Equality Auxiliary Transport Audit; do
    printf '\nChecking %s.lean\n' "$name"
    lean -DwarningAsError=true -s 65536 -o "$build/$name.olean" "$name.lean"
done
