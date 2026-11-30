"""Exact finite checks of the shared-product incidence algebra and raw landing."""

from collections import Counter
from functools import cache
from itertools import product
from math import lcm


def require(condition, label):
    if not condition:
        raise ArithmeticError(label)


@cache
def clocks(n):
    if n == 1:
        return 0, 0
    nxt = (3 * n + 1) // 2 if n % 2 else n // 2
    time, odds = clocks(nxt)
    return time + 1, odds + n % 2


def weight(p, q):
    t, a = clocks(p)
    u, b = clocks(q)
    return (t + 2 * a + 3 * u - b) % 7 - 3


def landing(n, p):
    x, t, a = n, 0, 0
    while x >= 2 * p:
        t += 1
        a += x % 2
        x = (3 * x + 1) // 2 if x % 2 else x // 2
    return x, t, a


def run():
    lo, hi = 60000, 120000
    lower = (5, 7, 11, 13)
    upper = (17, 19, 23, 29, 31)
    pairs = tuple(product(lower, upper))
    totals = Counter()
    direct_square = 0
    direct_mixed = 0
    direct_weight = 0
    direct_cross = 0
    for n in range(lo + 1, hi + 1):
        factors = [s * u for s, u in pairs if n % (s * u) == 0]
        row_sum = sum(weight(p, n // p) for p in factors)
        direct_square += row_sum**2
        direct_mixed += row_sum * len(factors)
        direct_weight += row_sum
        direct_cross += len(factors)**2
        for p in factors:
            q = n // p
            y, j, k = landing(n, p)
            tq, kq = clocks(q)
            require(p <= y < 2 * p, 'strict raw first-halving window')
            # G_N=2^j y/(3^k N), G_q=2^tq/(3^kq q), no floating arithmetic.
            gain_ratio_num = 2**j * y * 3**kq * q
            gain_ratio_den = 3**k * n * 2**tq
            require(y * 3**kq * 2**j * gain_ratio_den ==
                    p * 3**k * 2**tq * gain_ratio_num,
                    'terminal multiplicative identity')
            totals['raw landings'] += 1
    tuple_square = 0
    tuple_mixed = 0
    tuple_weight = 0
    tuple_cross = 0
    for s1, u1 in pairs:
        p1 = s1 * u1
        for r in range(lo // p1 + 1, hi // p1 + 1):
            tuple_weight += weight(p1, r)
        for s2, u2 in pairs:
            p2 = s2 * u2
            d = lcm(p1, p2)
            for r in range(lo // d + 1, hi // d + 1):
                n = r * d
                w1 = weight(p1, n // p1)
                w2 = weight(p2, n // p2)
                tuple_square += w1 * w2
                tuple_mixed += w1
                tuple_cross += 1
                if s1 != s2 and u1 != u2:
                    require(n // p1 == r * p2 and n // p2 == r * p1,
                            'disjoint residue rectangle')
                    totals['disjoint ordered incidences'] += 1
                else:
                    totals['shared ordered incidences'] += 1
    require((direct_square, direct_mixed, direct_weight, direct_cross) ==
            (tuple_square, tuple_mixed, tuple_weight, tuple_cross), 'moments')
    print('ordinary inputs', hi - lo)
    for label in sorted(totals):
        print(label, totals[label])
    print('first, mixed and squared weighted totals', direct_weight, direct_mixed, direct_square)
    print('unweighted second total', direct_cross)


if __name__ == '__main__':
    run()
