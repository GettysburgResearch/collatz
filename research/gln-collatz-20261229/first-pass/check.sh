#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
lean --version
for f in Carry Packets; do lean "$f.lean"; done
for f in Tiles Centers; do
  c++ -std=c++17 -O3 -Wall "$f.cpp" -o "$tmp/$f"
  "$tmp/$f"
done
for f in ends growth five route arms inertia; do python3 -B "$f.py"; done
