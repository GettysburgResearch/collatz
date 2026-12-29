#!/bin/sh
# Run with Lean 4.24, Python 3.10+ with NumPy, C++17 and GMP development files.
# No network access. To redo the separate textual audit pass a gln clone
# to first-pass/source_audit.py as described in first-pass/Source.md.
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export OPENBLAS_NUM_THREADS=1
unset PYTHONOPTIMIZE
sh first-pass/check.sh
for d in counts diagonal geometry independent individual intersections spectrum winners; do
  (
    cd "$d"
    for p in *.py; do
      printf '\nRunning %s/%s\n' "$d" "$p"
      python3 -B "$p"
    done
  )
done
for p in counts/floor geometry/check_records; do
  echo "Building $p"
  c++ -std=c++17 -O3 -Wall -Wextra "$p.cpp" -o "$tmp/test"
  "$tmp/test"
done
cd intersections
c++ -std=c++17 -O3 -Wall -Wextra box_costs.cpp -lgmpxx -lgmp -o "$tmp/box"
"$tmp/box" > "$tmp/box.txt"
cmp box_costs.txt "$tmp/box.txt"
c++ -O3 -Wall -Wextra -std=c++17 calendar.cpp -o "$tmp/calendar"
(
  "$tmp/calendar" 1ABAB 1 1
  "$tmp/calendar" 1ABAB 1 2
  "$tmp/calendar" 1ABAB2ABABAB 1 1
  "$tmp/calendar" 2ABAB2ABABAB 2 1
) > "$tmp/calendar.txt"
cmp calendar.txt "$tmp/calendar.txt"
c++ -O3 -std=c++17 -Wall -Wextra two_gaps.cpp -o "$tmp/two"
( "$tmp/two" 2; "$tmp/two" 3 ) > "$tmp/two.txt"
cmp two_gaps.txt "$tmp/two.txt"
"$tmp/two" binary > "$tmp/binary.txt"
cmp binary_control.txt "$tmp/binary.txt"
c++ -O3 -std=c++17 -Wall -Wextra greedy_controls.cpp -o "$tmp/greedy"
"$tmp/greedy" > "$tmp/greedy.txt"
cmp greedy_controls.txt "$tmp/greedy.txt"
echo 'Recomputed all five tables. All listed replays completed.'
