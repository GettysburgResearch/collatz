# Exact signed-zero landing replay

The default checker ran under ordinary Python and under optimization. The full outputs agreed byte for byte.

```text
Checked 8192 odd targets through 16383 by both exact rational orbits.
Maximum signed grade: 16 (first target attaining it: 13631).
Maximum positive landing date: 30 (first target attaining it: 13631).
Maximum last signed odd date: 42 (first target attaining it: 13631).
n=1: v=1/9, signed grade=1, first odd ordinary date=3, last signed odd date=0
n=3: v=67/27, signed grade=2, first odd ordinary date=5, last signed odd date=6
n=5: v=131/27, signed grade=2, first odd ordinary date=5, last signed odd date=7
n=7: v=329/81, signed grade=3, first odd ordinary date=6, last signed odd date=7
n=15: v=1801/81, signed grade=3, first odd ordinary date=7, last signed odd date=10
n=27: v=3035/243, signed grade=4, first odd ordinary date=7, last signed odd date=11
n=63: v=31771/243, signed grade=4, first odd ordinary date=9, last signed odd date=14
```
