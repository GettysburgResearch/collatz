#!/bin/sh
# Run from any directory. Run with 'full' to include the long descent check.
set -eu
cd "$(dirname "$0")"
case ${1:-quick} in
    quick|full) ;;
    *) echo "usage: $0 [quick|full]" >&2; exit 2 ;;
esac
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export OPENBLAS_NUM_THREADS=1
unset PYTHONOPTIMIZE
for d in algebra analytic critique cutoff; do
  (
    cd "$d"
    for p in check_*.py; do
      printf '\nRunning %s/%s\n' "$d" "$p"
      python3 -B "$p"
    done
  )
done
cd critique
echo "Running critique/probe.py"
python3 -B probe.py
for p in half adaptive; do
  echo "Building $p"
  c++ -std=c++17 -O3 -Wall -Wextra "$p.cpp" -o "$tmp/test"
  "$tmp/test"
done
if [ "${1:-quick}" = full ]; then
  echo "Building descent"
  c++ -std=c++17 -O3 -fopenmp -Wall -Wextra descent.cpp -o "$tmp/descent"
  OMP_NUM_THREADS=${OMP_NUM_THREADS:-4} "$tmp/descent"
else
  echo "Skipped the long middle range certificate. Use full for Gap (C78)."
fi
echo 'Requested continuation checks completed.'
