"""Small exact checks for PREFIX, CRITICALPAIR and SQRTROTATION.

All levels here have integral 2**L. The tests concern finite arithmetic,
not large-scale estimates, and require only the Python standard library.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import comb


def shortcut(x):
    return (3*x + 1)//2 if x % 2 else x//2


def record(x, t):
    odd = []
    for i in range(1, t + 1):
        if x % 2:
            odd.append(i)
        x = shortcut(x)
    return x, tuple(odd)


def reverse_numerator(t, positions):
    return sum(3**i << (t-r) for i, r in enumerate(positions))


def deadline(level, q):
    return (level*3**q - 1).bit_length()


def first_crossing(x, level, cap):
    q = 0
    for t in range(1, cap + 1):
        q += x % 2
        x = shortcut(x)
        if 2**t >= level*3**q:
            assert t == deadline(level, q)
            assert 2**t < 2*level*3**q
            return q
    return None


def prefix(level, q):
    t = deadline(level, q)
    return [int(first_crossing(x, level, t) is not None) for x in range(2**t)]


def reverse_checks():
    cells = reductions = late = 0
    for t in range(1, 14):
        hist = Counter()
        for x in range(2**t):
            y, odd = record(x, t)
            k = len(odd)
            pos = tuple(t+1-i for i in reversed(odd))
            num = reverse_numerator(t, pos)
            assert (y << t) == 3**k*x + num
            assert y % (3**k) == num*pow(2, -t, 3**k) % (3**k)
            hist[k, y % (3**k)] += 1
            cells += 1
            for level in (2, 4, 8):
                q = first_crossing(x, level, t)
                if q is None:
                    assert 2**t < level*3**k
                elif 2**t < level*3**k:
                    # Some reversed suffix undoes an earlier crossing.
                    r = t - deadline(level, q)
                    j = sum(i <= r for i in pos)
                    assert j == k - q
                    assert 2**r * level * 3**k <= 2**t * 3**j
                    late += 1
        for k in range(1, t+1):
            for r in range(1, k+1):
                naive = Counter()
                for (count, z), size in hist.items():
                    if count == k:
                        naive[z % (3**r)] += size
                weighted = Counter()
                for pos in combinations(range(1, t+1), r):
                    v = pos[-1]
                    residue = reverse_numerator(v, pos)*pow(2, -v, 3**r) % (3**r)
                    weighted[residue] += comb(t-v, k-r)
                assert naive == weighted and sum(naive.values()) == comb(t, k)
                reductions += 1
    print('Shortcut cells, reduced trit tables, reversed suffixes:', cells, reductions, late)


def average_square(mask, width):
    # K_width of a unit-cell mask is linear between integral knots.
    length = len(mask)
    value = sum(mask[j % length] for j in range(-width, width))
    total = 0
    for i in range(length):
        following = value + mask[(i+width) % length] - mask[(i-width) % length]
        total += value*value + value*following + following*following
        value = following
    return Fraction(total, 3*length*(2*width)**2)


def doubling_checks():
    cases = clipping = 0
    for level in (2, 3, 4, 5, 8, 16):
        masks = [prefix(level, q) for q in range(6)]
        for mask in masks:
            length = len(mask)
            discrepancy = Fraction(sum(abs(mask[i]-mask[(2*i+j) % length])
                                       for i in range(length) for j in (0, 1)), 2*length)
            for width in (1, 2, 4, 7, 13):
                diff = average_square(mask, width) - average_square(mask, 2*width)
                assert 0 <= diff <= 2*discrepancy
                cases += 1
        tests = [i**3 - 10*i for i in range(7)]
        means = [Fraction(sum(mask), len(mask)) for mask in masks]
        increments = [a-b for a, b in zip(tests, tests[1:])]
        mean = tests[-1] + sum(p*d for p, d in zip(means, increments))
        for x in range(len(masks[-1])):
            q = first_crossing(x, level, deadline(level, 5))
            index = 6 if q is None else q
            centered = sum((mask[x % len(mask)]-p)*d
                           for mask, p, d in zip(masks, means, increments))
            assert mean + centered == tests[index]
            clipping += 1
    print('Doubling norm inequalities, stopped summation identities:', cases, clipping)


def nonmeeting(x, s):
    y, a = record(x, s)
    z, b = record(x+1, s)
    return int(y != z or len(a) != len(b))


def grid_checks():
    cosets = grids = strict = 0
    for level in (2, 3, 5):
        for q in (1, 2, 3):
            mask = prefix(level, q)
            for i in (0, 1):
                k = q+i
                t = deadline(level, k)
                for s in (3, 4, 5):
                    event = [nonmeeting(x, s) for x in range(2**s)]
                    for a in range(0, 2**t, 3):
                        y = (3**k*(3*a+1))//(3*2**t)
                        assert sum(event[(y+3**k*j) % 2**s] for j in range(2**s)) == sum(event)
                        cosets += 1
                    # Hold the first variable fixed, with dyadic mesh 1/2**w.
                    # A nonconstant test of the other prefix times the binary event
                    # has a known torus mean by the coset calculation.
                    for bit in (0, 1):
                        agree = sum(2 + (mask[(i+1) % len(mask)] == bit)
                                    for i, v in enumerate(mask) if v == bit)
                        mean = Fraction(agree, 3*len(mask))
                        target = mean*Fraction(sum(event), 2**s)
                        B = t+s
                        for w in (1, 3):
                            size = 2**(B+w)
                            ys = ((3**(k+2)*j) % size for j in range(size))
                            count = sum(event[((y*3**k) >> (w+t)) % 2**s]
                                        for y in ys if mask[(y >> w) % len(mask)] == bit
                                        and mask[((3*y+2**w)//(3*2**w)) % len(mask)] == bit)
                            diff = abs(Fraction(count, size) - target)
                            assert diff <= Fraction(3, 2**w)
                            strict += bool(diff)
                            grids += 1
    assert strict
    print('Binary cosets, line grids, nonzero mesh errors:', cosets, grids, strict)


def rotation_checks():
    cases = 0
    for t, q in ((3, 2), (5, 3)):
        c = next(x for x in range(2**t) if len(record(x, t)[1]) == q)
        for a in range(2**10, 2**13):
            x = Fraction(a, 7)
            m = int(x) - (int(x)-c) % 2**t
            y, odd = record(m, t)
            assert len(odd) == q
            assert abs(m-x) < 32 and abs(y-x*3**q/2**t) < 48
            cases += 1
    print('Rotation representatives:', cases)


if __name__ == '__main__':
    reverse_checks()
    doubling_checks()
    grid_checks()
    rotation_checks()
