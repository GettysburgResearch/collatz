"""Exact finite lattice checks for Half.md. Run with python -B check_half.py."""

from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import product
from math import comb


def h1(length):
    return Fraction(comb(2*length, length) + comb(2*length, length+1), 4**length)


def insert(law):
    """Relative configurations in units of half the lattice distance."""
    result = defaultdict(Fraction)
    for sites, mass in law.items():
        free = [i for i in sites if i]
        weight = mass / 2**(len(free)+2)
        for move, birth in product((-1, 1), (0, 1)):
            for signs in product((-1, 1), repeat=len(free)):
                out = {0, -move*birth}
                for position, sign in zip(free, signs):
                    out.add(position + (sign-move)//2)
                result[tuple(sorted(out))] += weight
    assert sum(result.values()) == 1
    return result


@lru_cache(maxsize=8192)
def overhang(sites, split, m):
    """Average final color probability. Discard cross-side collisions.

    A split of zero treats all sites as belonging to one group.
    Use a moving origin so each ordinary walk step adds zero or one.
    """
    if not m:
        return Fraction(1, 2**(len(sites)-1))
    total = Fraction()
    for bits in product((0, 1), repeat=len(sites)):
        out = tuple(i+e for i, e in zip(sites, bits))
        if split and out[split-1] == out[split]:
            continue
        count_left = len(set(out[:split]))
        shifted = tuple(sorted({i-out[0] for i in out}))
        total += overhang(shifted, count_left, m-1)
    return total / 2**len(sites)


def verify(h, m, law):
    wall = free = Fraction()
    for sites, mass in law.items():
        free += mass * overhang(sites, 0, m)
        left = tuple(i for i in sites if i <= 0)
        right = tuple(i+1 for i in sites if i >= 0)
        wall += mass * overhang(left+right, len(left), m)
    assert 2*wall == h1(h+m)
    assert free*h1(m) <= 2*wall


if __name__ == "__main__":
    current = {(0,): Fraction(1)}
    for h in range(5):
        for m in range(6):
            verify(h, m, current)
        print(f"h={h} m=0..5 configurations={len(current)} passed")
        if h < 4:
            current = insert(current)
