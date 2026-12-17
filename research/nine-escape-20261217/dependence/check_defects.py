"""Exact finite checks for DEFECTS.md. These are not a proof of the interval theorem."""
from fractions import Fraction
from itertools import combinations, product
from math import gcd
from random import Random


def check(condition, data):
    if not condition:
        raise ArithmeticError(data)


def v(n, p):
    if n == 0:
        raise ValueError('zero')
    e = 0
    while n % p == 0:
        n //= p
        e += 1
    return e


def strip(n):
    return abs(n) // (2**v(n, 2) * 3**v(n, 3))


def check_shift(x, length, rng, alternating):
    steps = []
    states = [x]
    for _ in range(length):
        a = v(3*x + 1, 2)
        steps.append(a)
        x = (3*x + 1) >> a
        states.append(x)
    if alternating:
        shifts = [0] + [{1: 7, 2: 5}.get(a, 0) for a in steps]
        den = 1
    else:
        den = 6
        shifts = [Fraction(rng.randint(-6, 6), rng.choice([1, 2, 3, 6]))
                  for _ in range(length + 1)]
    y = [int((s + p)*den) for s, p in zip(states, shifts)]
    entries = []
    n = 0
    for i, a in enumerate(steps):
        l = int(den * (1 - 3 * shifts[i]))
        r = int(den * shifts[i+1])
        err = l + 2**a * r
        check(2**a*y[i+1] == 3*y[i] + err, (steps, i, err))
        if alternating and i:
            check((err == 0) == (steps[i-1:i+1] in [[1, 2], [2, 1]]), (steps, i))
        if err:
            for u, w in [(n, l), (n+a, r)]:
                if w:
                    entries.append((u, length-i-1, w))
        n += a
    check(all(s <= a and t >= b for (s, t, _), (a, b, _) in zip(entries, entries[1:])), steps)
    coords = [3**length*y[0]] + [2**s*3**t*w for s, t, w in entries]
    check(sum(coords) == 2**n*y[-1], coords)
    return coords, entries, y[0], n


def check_signed(coords, entries, y, n):
    check(coords[0] > sum(map(abs, coords[1:])), coords)
    x = list(coords)
    # With strict dominance no zero subsum can remove the first coordinate.
    removed = 0
    while True:
        cut = next((c for k in range(2, len(x)) for c in combinations(range(1, len(x)), k)
                    if sum(x[i] for i in c) == 0), None)
        if cut is None:
            break
        x = [a for i, a in enumerate(x) if i not in cut]
        removed += len(cut)
    g = gcd(*x)
    x = [a // g for a in x]
    h = max(map(abs, x))
    val = Fraction(1, 2**v(sum(x), 2)) * 2**v(x[0], 2)
    for a in x:
        val *= strip(a)
    rhs = Fraction(y, 2**n)
    for _, _, w in entries:
        rhs *= abs(w)
    check(Fraction(1, len(x)*h) <= val <= rhs, (x, rhs, val))
    return removed


def main():
    rng = Random(895241)
    splits = tests = unpaired = cuts = 0
    for size in range(1, 13):
        for j in range(400):
            x = rng.randrange(10**8, 10**12) | 1
            coords, entries, y, n = check_shift(x, size, rng, j % 2 == 0)
            splits += 1
            if size <= 4 and coords[0] > sum(map(abs, coords[1:])):
                cuts += check_signed(coords, entries, y, n)
                tests += 1
    for a, b in product(range(1, 25), repeat=2):
        p = {1: 7, 2: 5}.get(a, 0)
        q = {1: 7, 2: 5}.get(b, 0)
        check((1 + 2**b*q == 3*p) == ((a, b) in [(1, 2), (2, 1)]), (a, b))
        unpaired += 1
    # Sparse lists with intentional vanishing signed pairs and a nonzero sum.
    extra = 0
    for n in range(10, 101):
        entries = [(i, n-i-1, w) for i in (0, 2, 5) for w in (-1, 1)]
        coords = [3**n*2**n] + [2**s*3**t*w for s, t, w in entries]
        extra += check_signed(coords, entries, 2**n, n)
    print(dict(splits=splits, signed=tests, removed=cuts, extra_removed=extra, pairs=unpaired))


if __name__ == '__main__':
    main()
