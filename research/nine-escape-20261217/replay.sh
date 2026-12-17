#!/usr/bin/env bash
# Run from any directory with bash. These replays test finite statements.
set -euo pipefail
cd "$(dirname "$0")"
python_bin="${PYTHON:-python3}"
lean_bin="${LEAN:-lean}"
unset PYTHONOPTIMIZE
"$python_bin" -B -c 'import sympy, sys; print(sys.version); print("SymPy", sympy.__version__); assert __debug__'
"$lean_bin" --version
total=0
for file in bridge/check_*.py coordinator/check_*.py dependence/check_*.py nine/check_*.py; do
    printf '\n=== %s ===\n' "$file"
    "$python_bin" -B "$file"
    total=$((total+1))
done
for file in */*.lean; do
    printf '\n=== %s ===\n' "$file"
    "$lean_bin" "$file"
done
printf '\nCompleted %s Python replays and the Lean files above.\n' "$total"
