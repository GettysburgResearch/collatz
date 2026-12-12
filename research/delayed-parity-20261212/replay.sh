#!/usr/bin/env bash
# Run the finite controls for the delayed parity notes.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
case "${1:-}" in
  ""|--lean) ;;
  *) printf 'Usage: bash replay.sh [--lean]\n' >&2; exit 2 ;;
esac

count=0
for file in */*.py; do
  printf '\nChecking %s\n' "$file"
  ( cd -- "${file%/*}" && python3 -X utf8 -B "${file##*/}" )
  count=$((count+1))
done
printf '\nPassed %s Python controls.\n' "$count"

if [[ "${1:-}" == --lean ]]; then
  count=0
  for file in */*.lean; do
    printf '\nChecking %s\n' "$file"
    ( cd -- "${file%/*}" && lean -DwarningAsError=true "${file##*/}" )
    count=$((count+1))
  done
  printf '\nPassed %s Lean files.\n' "$count"
fi
