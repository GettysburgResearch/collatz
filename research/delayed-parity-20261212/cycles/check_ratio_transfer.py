"""Integer certificate for backward tag pairs at all rational 3-adic units.

The clock is rounded down, with a uniform measure correction in the note.
All other upper bounds use integers. Run with Python 3.10 or later.
"""

from collections import Counter, defaultdict
from functools import lru_cache

H = 1_000_000
G = 1_584_962
S = 1 << 20
T = 4096


def check(ok):
    if not ok:
        raise ArithmeticError("transfer certificate failed")


def clock(z, n):
    # z is twice the phase in millionths.
    return tuple((z + 2*G*(i+1)) // (2*H) - (z + 2*G*i) // (2*H)
                 for i in range(n-1))


def tests(n, a, b):
    cuts = {i*G % H for i in range(1-n, n)}
    return sorted({a, b} | {d for d in cuts if a < d < b})


def distribution(n, d):
    cuts = sorted({H} | {(-i*G-e) % H for i in range(n) for e in (0, d)})
    data = Counter()
    for a, b in zip(cuts, cuts[1:]):
        z = a + b
        pair = clock(z, n), clock(z + 2*d, n), (z + 2*d) // (2*H)
        data[pair] += b-a
    check(sum(data.values()) == H)
    return data


@lru_cache(None)
def carries(w):
    v = [(0, 0)]
    b = 0
    for j in range(len(w) + 1):
        v = [(3*c + (a << b), a) for c, p in v for a in (0, 1)
             if not (j and w[j-1] == 1 and p > a)]
        if j < len(w):
            b += w[j]
    check(len({c % 3**(len(w)+1) for c, _ in v}) == len(v))
    return tuple(c for c, _ in v)


@lru_cache(None)
def log_upper(a, b):
    check(a >= b > 0)
    return (a**T).bit_length() - (b**T).bit_length() + 1


@lru_cache(None)
def power_floor(m, j):
    # floor(S m^(j/100)), never floating point
    u, v = S, m*S + 1
    target = (S**100) * (m**j)
    while u+1 < v:
        mid = (u+v)//2
        if mid**100 <= target:
            u = mid
        else:
            v = mid
    check(u**100 <= target < (u+1)**100)
    return u


@lru_cache(None)
def delayed(pair, j):
    u, v, k = pair
    n = len(u) + 1
    exact = Counter(x - (y << k) for x in carries(u) for y in carries(v))
    hist = defaultdict(int)
    for c, m in exact.items():
        hist[c % (3**n)] += power_floor(m, j) + 1
    a, b, partial = 1, 1, 0
    # After the nonzero terms the numerator stays fixed and the
    # denominator increases, so there is no need to pad with zeros.
    for l, weight in enumerate(sorted(hist.values(), reverse=True), start=1):
        partial += weight
        divisor = power_floor(l, j)
        if partial*b > a*divisor:
            a, b = partial, divisor
    return log_upper(a, b)


@lru_cache(None)
def direct(pair, q):
    u, v, k = pair
    mod = 3**(len(u) + 1)
    count = [0]*mod
    values = [(y << k) % mod for y in carries(v)]
    for x in carries(u):
        t = (x*q) % mod
        for y in values:
            count[t-y] += 1  # Python's negative index adds mod.
    return log_upper(max(count), 1)


def bound(n, a, b, func, choices):
    rows = [distribution(n, d) for d in tests(n, a, b)]
    top = max(sum(length * func(pair, c) for pair, length in row.items())
              for c in choices for row in rows)
    upper = (top + n*T-1)//(n*T)  # log rate in millionths
    check(upper < 659_500)
    return upper


if __name__ == "__main__":
    check((1 << G) < 3**H < (1 << (G+1)))
    check(659_500 + 2*7*6 < 660_000)
    units = [q for q in range(1, 729) if q % 3 and q % 81 != 1]
    check(len(units) == 477)
    print("direct", len(units), bound(6, 0, H//2, direct, units))
    for n in range(4, 8):
        items = [(0, 170000, 75), (170000, 245000, 76), (245000, H//2, 79)]
        print("delayed", n, [bound(n, a, b, delayed, [j]) for a, b, j in items])
