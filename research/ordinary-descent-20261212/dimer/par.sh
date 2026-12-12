#!/bin/sh
set -eu
clang -isystem "$(gcc -print-file-name=include)" -pthread -DJOIN_THREADS=4 -Wall -Wextra -O3 -std=c23 -c join.c -o par.o
gcc -pthread par.o -o join
