#!/usr/bin/env bash
# Supply the Lean 4.24.0 executable on PATH and the compiled Mathlib via LEAN_PATH.
set -euo pipefail
cd "$(dirname "$0")/.."
work="$(mktemp -d)"
trap 'rm -rf -- "$work"' EXIT
mkdir -p "$work"/{winners,synchronous}
export LEAN_PATH="$work:${LEAN_PATH:?Supply the mathlib build path via LEAN_PATH}"
lean --version
for f in winners/Align synchronous/{Signed,Packing,Gain,Existence,Basin,Neighbors,Lift,Deadline,Bridge,Trit,Mersenne,Blocks}
do
    echo "Checking $f"
    lean -j 3 -DwarningAsError=true -o "$work/$f.olean" "$f.lean" | tee "$work/log"
    if grep -q 'sorryAx' "$work/log"; then exit 1; fi
done
for f in clock replay sieve mersenne
do
    python3 -B "synchronous/$f.py"
done
