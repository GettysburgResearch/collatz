#!/bin/sh
# Invoke with Lean 4.26.0 and mathlib v4.26.0 on LEAN_PATH.
set -eu
cd "$(dirname "$0")"
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
export LEAN_PATH="$out${LEAN_PATH:+:$LEAN_PATH}"
for mod in Grid Count PowerCount; do
    echo "Checking $mod"
    lean -DwarningAsError=true -o "$out/$mod.olean" "$mod.lean"
done
