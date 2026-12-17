#!/bin/sh
# Invoke with Lean 4.26.0 and Mathlib v4.26.0 available on LEAN_PATH.
set -eu
cd "$(dirname "$0")"
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
export LEAN_PATH="$out${LEAN_PATH:+:$LEAN_PATH}"
for mod in Bounds Clock Orbit Power Squares Conclusion Frames Visits Launch Heights JetBounds ExactSquare; do
    echo "Checking $mod"
    lean -DwarningAsError=true -o "$out/$mod.olean" "$mod.lean"
done
