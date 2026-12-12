#!/usr/bin/env bash
# Run with bash. Existing Mathlib oleans must be available on LEAN_PATH.
set -euo pipefail
cd "$(dirname "$0")"
build=$(mktemp -d)
trap 'rm -rf "$build"' EXIT
lean --version
for f in */*.lean; do
    echo "Checking $f"
    lean -DwarningAsError=true "$f"
done
for f in coordinates/obstruction.py */check_*.py; do
    echo "Checking $f"
    python3 -B "$f"
done
echo "Checking finite potentials"
"${CXX:-c++}" -std=c++17 -O3 -Wall -Wextra -Werror coordinates/threes.cpp -o "$build/threes"
"$build/threes"
echo "Packet replay passed"
