"""Finite controls for ARM.md and GAUGE.md.

Run with python3 -B check_gauge.py. No probability estimates are tested.
"""
from fractions import Fraction
from functools import lru_cache
from math import comb

from check_transfer import require, shortcut


def v2(n):
    return (abs(n) & -abs(n)).bit_length() - 1 if n else float("inf")


def pair_step(k, c, bit):
    e = (bit + c) % 2
    new_k = k + e - bit
    if new_k == -1:
        return 1, (1 - 3 * c) // 2, True
    return new_k, (3**e * c + e - 3**new_k * bit) // 2, False


def check_steps():
    transitions = 0
    for k in range(80):
        v = v2(3**k - 1)
        if k:
            require(v <= v2(k) + 2, k, v)
        for c in range(-192, 193):
            next_c = []
            for bit in (0, 1):
                x = 200 + bit
                y = 3**k * x + c
                l, z, reverse = pair_step(k, c, bit)
                a, b = shortcut(x), shortcut(y)
                if reverse:
                    a, b = b, a
                require(l == abs(k + y % 2 - bit), k, c, bit, l)
                require(b == 3**l * a + z, k, c, bit, z)
                require(2 * 3**k * abs(z) <= 3**l * (3**bit * abs(c) + 2 * 3**k))
                next_c.append(z)
                transitions += 1
            if k and c % 2 == 0:
                if v2(c) < v:
                    require(all(v2(z) == v2(c) - 1 for z in next_c), k, c)
                else:
                    require(any(v2(z) == v - 1 for z in next_c), k, c)
    return transitions


def check_fusion(bound):
    largest = 0
    for start in range(1, bound + 1):
        c = start
        length = 0
        while c:
            k, z, reverse = pair_step(0, c, 0)
            length += 1
            require(not reverse and k == c % 2)
            if k:
                while z % 2 == 0:
                    k, z, reverse = pair_step(k, z, 0)
                    length += 1
                    require(not reverse and k == 1)
                k, z, reverse = pair_step(k, z, 1)
                length += 1
                require(not reverse and k == 0)
            require(0 <= z < c, start, c, z)
            c = z
        largest = max(largest, length)
    return largest


@lru_cache(None)
def path(x, t):
    if t == 0:
        return x, 0
    y, q = path(shortcut(x), t - 1)
    return y, q + x % 2


@lru_cache(None)
def first_correction(x):
    """exp(theta) using first visit to 1. Checks only this finite population."""
    y, q, t = x, 0, 0
    while y != 1:
        require(t < 1000, x)
        y, q, t = shortcut(y), q + y % 2, t + 1
    return Fraction(1 << t, 3**q * x)


def same_mod_period(ratio):
    while ratio > 1 and ratio.numerator % 4 == 0:
        ratio *= Fraction(3, 4)
    while ratio < 1 and ratio.denominator % 4 == 0:
        ratio *= Fraction(4, 3)
    return ratio == 1


def check_arms():
    checked = agreed = 0
    for t in range(1, 10):
        for x in range(1, (1 << t) + 1):
            z, q = path(x, t)
            for j in range(1, 4):
                for u in range(2 * 3**j):
                    if u % 3 == 0:
                        continue
                    y = 3**j * x + u
                    w, r = path(y, t)
                    zl, ql = path(x + (1 << t), t)
                    wl, rl = path(y + (3**j << t), t)
                    require((q, r) == (ql, rl))
                    require((zl - z, wl - w) == (3**q, 3**(j + r)))
                    require((q == j + r and z == w) == (ql == j + rl and zl == wl))
                    checked += 1
                    if q == j + r and z == w:
                        agreed += 1
                        require(same_mod_period(
                            first_correction(y) / first_correction(x) * Fraction(y, 3**j * x)
                        ), t, x, j, u)
    require(agreed)
    return checked, agreed


def check_likelihood():
    cells = 0
    for t in range(1, 49):
        for tilt in [Fraction(1, 128), Fraction(3, 211)]:
            weights = [(1 + tilt)**q * (1 - tilt)**(t - q) for q in range(t + 1)]
            fair = [Fraction(comb(t, q), 1 << t) for q in range(t + 1)]
            second = (1 + tilt**2)**t
            require(sum(p * w for p, w in zip(fair, weights)) == 1)
            require(sum(p * w**2 for p, w in zip(fair, weights)) == second)
            for threshold in (1, 2, 4):
                kept = sum(p * min(threshold, w) for p, w in zip(fair, weights))
                require(1 - second / threshold <= kept <= 1)
                cells += t + 1
    return cells


if __name__ == "__main__":
    print(f"Oriented one-step updates including holding checks: {check_steps()}")
    print(f"Max explicit fusion time for offsets 1 to 2000: {check_fusion(2000)}")
    a, b = check_arms()
    print(f"Affine arms: {a}, agreeing pairs with angle identity: {b}")
    print(f"Tilted grade cells checking thinning: {check_likelihood()}")
