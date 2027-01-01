#!/bin/sh
# Run with "sh replay.sh". No writes in the checkout.
set -eu
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
unset PYTHONOPTIMIZE
python3 -B -c 'import numpy, sympy, sys; assert __debug__; print(sys.version.split()[0], "numpy", numpy.__version__, "sympy", sympy.__version__)'
tmpdir=$(mktemp -d)
trap 'rm -f "$tmpdir/clock-floor"; rmdir "$tmpdir"' EXIT
"${CXX:-g++}" -std=c++17 -O3 positivity/check_floor.cpp -o "$tmpdir/clock-floor"
"$tmpdir/clock-floor"
for test in check_*.py positivity/check_*.py reciprocity/check_*.py
do
    printf '\n%s\n' "$test"
    python3 -B "$test"
done
