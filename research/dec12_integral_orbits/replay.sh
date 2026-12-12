#!/usr/bin/env bash
# Run with bash. Existing Mathlib oleans must be available on LEAN_PATH.
set -euo pipefail
cd "$(dirname "$0")"
build=$(mktemp -d)
trap 'rm -rf "$build"' EXIT
if (( $# > 1 )) || [[ ${1:-} != "" && ${1:-} != --growth67 ]]; then
    echo "Usage: bash replay.sh [--growth67]" >&2
    exit 2
fi
unset PYTHONOPTIMIZE
lean --version
export LEAN_PATH="$build:${LEAN_PATH:-}"
for f in */*.lean; do
    echo "Checking $f"
    if [[ "$f" == ladder/Ladder.lean ]]; then
        (cd ladder && lean -DwarningAsError=true -o "$build/Ladder.olean" Ladder.lean)
    else
        lean -DwarningAsError=true "$f"
    fi
done
for f in coordinates/obstruction.py */check_*.py; do
    echo "Checking $f"
    python3 -B "$f"
done
echo "Checking finite potentials"
"${CXX:-c++}" -std=c++17 -O3 -Wall -Wextra -Werror coordinates/threes.cpp -o "$build/threes"
"$build/threes"
if [[ ${1:-} == --growth67 ]]; then
    echo "Checking the 67-bit uphill search"
    clang -std=c23 -O3 -Wall -Wextra -Werror -isystem "$(gcc -print-file-name=include)" \
        -c coordinates/growth.c -o "$build/growth.o"
    gcc -pthread "$build/growth.o" -o "$build/growth"
    python3 -B coordinates/check_growth.py "$build/growth"
    "$build/growth" 67 46 0 2 | diff - coordinates/growth67.txt
fi
echo "Packet replay passed"
