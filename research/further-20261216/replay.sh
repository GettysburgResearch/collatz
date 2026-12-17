#!/bin/sh
# Run from a Lean 4.26.0 environment with mathlib v4.26.0 on LEAN_PATH.
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export LEAN_PATH="$tmp${LEAN_PATH:+:$LEAN_PATH}"
g++ -std=c++20 -Wall -Wextra -O3 states/check_binary.cpp -o "$tmp/check_binary"
"$tmp/check_binary" > "$tmp/degree.log" 2>&1 &
degree_pid=$!
sh offsets/check.sh
for mod in pressure/Heat pressure/TripleDigits pressure/PairDigits words/Roots words/Orders words/Torus words/Five words/Cubic words/Lacunary bands/Bands bands/Scale sieve/Replay states/Grid states/Count states/PowerCount; do
    echo "Checking $mod"
    lean -DwarningAsError=true -o "$tmp/${mod##*/}.olean" "$mod.lean"
done
python -B offsets/check_quartic.py
python -B offsets/check_sixpower.py
python -B offsets/check_laurent.py
python -B words/check_coefficients.py
python -B words/check_curve4.py
python -B offsets/check_moments.py
python -B words/check_tiny.py
python -B words/check_five.py
python -B words/check_cubic.py
python -B words/check_six.py
python -B words/check_movingsix.py
python -B words/check_taylor.py
python -B bands/check_pure.py
python -B states/check_odd.py
python -B states/check_cube.py
python -B states/check_band.py
python -B offsets/check_unitspan.py
python -B inverse/check_restrict.py
python -B pressure/check_fair.py
python -B pressure/check_landings.py
python -B pressure/check_central.py
python -B bands/check_dual.py
python -B bands/check_six.py
python -B bands/check_interval.py
python -B bands/check_small.py
python -B sieve/check_quartic.py
python -B bands/check_bands.py
python -B bands/check_offsets.py
python -B bands/check_fractional.py
python -B bands/check_affine.py
python -B bands/check_shifts.py
python -B bands/check_release.py
python -B sieve/check_flood.py
python -B sieve/examples.py
python -B sieve/trit_check.py
python -B sieve/regeneration_check.py
python -B inverse/check_routing.py
python -B inverse/check_arrivals.py
python -B inverse/check_chronology.py
python -B inverse/check_gain.py
python -B states/check_windows.py
python -B states/check_simple.py
python -B states/check_fourth.py
python -B states/check_growth.py
python -B inverse/check_contacts.py --max-y 2000000 --forward-y 10000 --arms 20
result=0
wait "$degree_pid" || result=$?
cat "$tmp/degree.log"
exit "$result"
