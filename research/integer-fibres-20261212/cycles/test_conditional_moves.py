"""Small exact checks for ConditionalMoves.md. No asymptotic inputs."""

from collections import defaultdict
from fractions import Fraction
from itertools import combinations, product
from math import prod


def check_rounding():
    # Exact gap products and interpolation for geometric data at integer nodes.
    seen = 0
    for count in range(2, 7):
        for nodes in combinations(range(9), count):
            a = [prod(x - z for z in nodes if z != x) for x in nodes]
            v = prod(y - x for x, y in combinations(nodes, 2))
            assert v > 0 and all(v % u == 0 for u in a)
            for r in (Fraction(33, 32), Fraction(31, 32)):
                f = [Fraction(121, 3) * r**x for x in nodes]
                y = [round(z) for z in f]
                lf = sum(z / u for z, u in zip(f, a))
                ly = sum(Fraction(z, u) for z, u in zip(y, a))
                err = max(abs(z - w) for z, w in zip(f, y))
                assert abs(lf - ly) <= count * err
                assert (v * ly).denominator == 1
                assert not (count * err < abs(lf) and
                            v * (abs(lf) + count * err) < 1)
                seen += 1
    return seen


def orbit(x, steps, odd):
    xs, word, sums = [x], [], [0]
    for _ in range(steps):
        if odd:
            x = 3 * x + 1
            a = (x & -x).bit_length() - 1
            x >>= a
        else:
            a = x % 2
            x = (3**a * x + a) // 2
        xs.append(x)
        word.append(a)
        sums.append(sums[-1] + a)
    return xs, word, sums


def phase(t, odd):
    # Return floor(t*alpha) and D_0**{t*alpha}, exactly.
    if odd:
        u = (3**t).bit_length() - 1
        return u, Fraction(3**t, 2**u)
    u = 0
    while 3**u < 2**t:
        u += 1
    return -u, Fraction(3**u, 2**t)


def check_orbits(odd):
    d = 2 if odd else 3
    tmax, n = 13, 5
    table = {x: orbit(x, tmax + n, odd)
             for x in range(257, 769, 2 if odd else 1)}
    # The common bound here covers even the small test states.
    r = max((max(xs) + min(xs) - 1) // min(xs)
            for xs, _, _ in table.values())
    c = 2
    while d**(c - 2) < r:
        c += 1
    ph = [phase(t, odd) for t in range(tmax)]
    count = 0
    for x1, x2 in combinations(table, 2):
        xs, a, aa = table[x1]
        ys, b, bb = table[x2]
        classes = defaultdict(list)
        for t in range(tmax):
            if a[t:t+n] == b[t:t+n]:
                assert (xs[t] - ys[t]) % (2**n) == 0
                classes[aa[t] - bb[t]].append(t)
        for ts in classes.values():
            u = ts[0]
            if xs[u] == ys[u]:
                continue
            q = d**c * (xs[u] - ys[u]) // 2**n
            assert q != 0
            for t in ts[1:]:
                floor, z = ph[t-u]
                sign = -1 if odd else 1
                g = floor + sign * (aa[t] - aa[u])
                assert g == floor + sign * (bb[t] - bb[u])
                f = z * Fraction(d)**g
                assert 0 <= xs[t] - f * xs[u] <= r * (t-u)
                assert 0 <= ys[t] - f * ys[u] <= r * (t-u)
                assert -c <= g <= c
                num = d**(c-g) * (xs[t] - ys[t])
                assert num % 2**n == 0
                v = num // 2**n
                assert 2**n * abs(z*q - v) <= 2*d**(2*c)*r*(t-u)
                count += 1
    assert count > 100
    return count


def check_tuples():
    # For every collection of three two-element subsets a pair of
    # simultaneous tests survives, since 3 * 2**2 < 4**2.
    e = range(4)
    tested = 0
    for sets in product(combinations(e, 2), repeat=3):
        assert any(all(x not in s or y not in s for s in sets)
                   for x, y in product(e, e))
        tested += 1
    return tested


if __name__ == "__main__":
    print("rounding checks", check_rounding())
    print("shifted congruences, shortcut", check_orbits(False))
    print("shifted congruences, odd", check_orbits(True))
    print("tuple checks", check_tuples())
