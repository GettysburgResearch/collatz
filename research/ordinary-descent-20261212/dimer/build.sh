#!/bin/sh
set -eu
for name in hscan join
do
    clang -isystem "$(gcc -print-file-name=include)" -Wall -Wextra -O3 -std=c23 -c "$name.c" -o "$name.o"
    gcc "$name.o" -o "$name"
done
