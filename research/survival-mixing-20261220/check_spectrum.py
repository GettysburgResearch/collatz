"""Numerical diagnostics for SPECTRUM.md. Python standard library, no fitting."""
from argparse import ArgumentParser
from functools import lru_cache
from math import asin, cos, exp, log, log2, pi, sqrt, erfc
from random import Random

RHO = 1 - log2(3) / 2
WIDTH = 11
PERIOD = 1 << WIDTH


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def block(x):
    m = 1
    for _ in range(WIDTH):
        if x & 1:
            m *= 3
        x = step(x)
    return m, x


TABLE = tuple(map(block, range(PERIOD)))


@lru_cache(maxsize=200000)
def small(x, limit):
    while x > 1 and x != 5 and limit:
        x = step(x)
        limit -= 1
    return int(x == 5) if x in (1, 5) else -1


def hit(x, limit):
    while limit >= WIDTH and x > 5*PERIOD:
        # Every pre-boundary state here is above 5.
        m, b = TABLE[x & (PERIOD-1)]
        x = (x >> WIDTH)*m + b
        limit -= WIDTH
    return small(x, limit)


def prediction(lam, s):
    # Integral of cos(2*pi*s*y) against the normalized limit for u <= lam.
    if lam == 1:
        return erfc(RHO**1.5*abs(s))
    theta = asin(sqrt(lam))
    count = 4000
    return 2/pi * theta/count * sum(
        exp(-RHO**3*s*s/cos(theta*(j+0.5)/count)**2) for j in range(count)
    )


def trial(n, count, seed, configurations):
    rng = Random(seed+n)
    total = 0.0
    sums = [[0.0]*3 for _ in configurations]
    constants = [(int(n*lam), 3**round(s*sqrt(n))) for lam, s in configurations]
    for _ in range(count):
        # Sample a uniform ordinary X and a 64-bit subcell, then weight to log.
        a = (1 << (n+64)) + rng.getrandbits(n+64)
        weight = (1 << (n+64))/a/log(2)
        total += weight
        base = hit(a >> 64, 12*n)
        assert base >= 0
        for (k, mul), record in zip(constants, sums):
            w = n-k+64
            b = a if k == n else ((a >> w) << w) + rng.getrandbits(w)
            p = b*mul
            other = p >> (p.bit_length()-n-1)
            assert other.bit_length() == n+1
            value = hit(other, 12*n)
            assert value >= 0
            record[0] += weight*base
            record[1] += weight*value
            record[2] += weight*(base != value)
    for (lam, s), record in zip(configurations, sums):
        p, q, disagree = [z/total for z in record]
        actual = 1-disagree/(2*p*(1-p))
        print(f"{n:5d} {lam:.2f} {s:.1f} {p:.5f} {q:.5f} {actual: .5f} "
              f"{prediction(lam, round(s*sqrt(n))/sqrt(n)): .5f}", flush=True)


def main():
    parser = ArgumentParser()
    parser.add_argument("--count", type=int, default=4000)
    parser.add_argument("--sizes", type=int, nargs="+", default=[256, 1024])
    args = parser.parse_args()
    rng = Random(838)
    for _ in range(2000):
        y = rng.getrandbits(rng.randrange(1, 151)) + 1
        length = rng.randrange(500)
        assert hit(y, length) == small(y, length)
    for s in (0, 1, 4, 10):
        assert abs(prediction(1-1e-12, s) - prediction(1, s)) < 2e-6
    print("visits to 5, until 5 or 1, check by 12n, weighted samples per octave", args.count)
    print("    n  cut   s  mean X  mean Y  observed  limit")
    for n in args.sizes:
        trial(n, args.count, 824876, [(0.25, 0), (0.5, 0), (0.75, 0),
                                       (0.5, 4), (1, 2), (1, 5), (1, 10)])


if __name__ == "__main__":
    main()
