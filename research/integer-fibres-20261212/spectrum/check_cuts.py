"""Finite variation and interval checks for CUTS.md."""
from collections import Counter
from itertools import product


def compare(v):
    true, signed = Counter(), Counter()
    for h in range(min(v), max(v)):
        true[tuple(i for i, a in enumerate(v) if a <= h)] += 1
    down = 0
    for i, (a, b) in enumerate(zip(v, v[1:])):
        signed[tuple(range(i+1))] += b-a
        down += max(a-b, 0)
    assert sum(true.values()) == max(v)-min(v)
    assert sum(abs(true[k]-signed[k]) for k in true.keys() | signed.keys()) <= 4*down
    changes = sum(a != b for a, b in zip(v, v[1:]))
    if changes >= 2:
        assert 1+changes <= 3*(changes-int(v[0] != v[-1]))


def shortcut(x):
    return (3*x+1)//2 if x % 2 else x//2


def check(l):
    counts = []
    for x in range(2**l):
        q = 0
        for j in range(l):
            q += x % 2
            x = shortcut(x)
        counts.append(q)
    assert min(counts) == 0 and max(counts) == l


if __name__ == "__main__":
    tested = 0
    for n in range(1, 8):
        for v in product(range(5), repeat=n):
            compare(v)
            tested += 1
    print("grade vectors", tested)
    for l in range(1, 17):
        check(l)
    print("intervals through length", 2**l)
