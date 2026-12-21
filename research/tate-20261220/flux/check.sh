#!/usr/bin/env bash
# Run with Lean 4.24.0 on PATH and the compiled mathlib paths in LEAN_PATH.
set -euo pipefail
cd "$(dirname "$0")/.."
work="$(mktemp -d)"
trap 'rm -rf -- "$work"' EXIT
mkdir -p "$work"/{winners,synchronous,flux}
export LEAN_PATH="$work:${LEAN_PATH:?Supply the mathlib build path via LEAN_PATH}"
lean --version
for f in winners/Align synchronous/{Packing,Gain} flux/{Scales,Cut,Records}
do
    echo "Checking $f"
    lean -j 3 -DwarningAsError=true -o "$work/$f.olean" "$f.lean" | tee "$work/log"
    if grep -q 'sorryAx' "$work/log"; then exit 1; fi
done
python3 -B flux/check_patches.py
python3 -B flux/check_trit.py
