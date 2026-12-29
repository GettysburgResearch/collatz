"""Exact finite checks of Leakage (3), truncated jointly by gaps and ancestor."""
from fractions import Fraction as F
from itertools import product

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def code(n, limit, cap):
    p = 3**n
    hits = {}
    aliases = 0
    for gaps in product(range(1, limit+1), repeat=n):
        s = 0
        z = 0
        for i, g in enumerate(gaps):
            s += g
            z += F(3**i, 2**s)
        y0 = z.numerator * pow(z.denominator, -1, p) % p
        if y0 % 2 == 0:
            y0 += p
        a = F(p, 2**s)
        y = y0
        assert y > z and y - 2*p < 0
        while y <= z + a*cap:
            x = (y-z)/a
            assert x.denominator == 1 and x >= 1 and x % 2 and x not in hits
            hits[int(x)] = (s, y, z)
            aliases += int(y != y0)
            y += 2*p
    return hits, aliases


def forward(n, limit, cap):
    hits = {}
    for x in range(1, cap+1, 2):
        m = x
        u = 0
        for _ in range(n):
            m = 3*m + 1
            g = (m & -m).bit_length() - 1
            if g > limit:
                break
            m >>= g
            u += g
        else:
            hits[x] = u, m
    return hits


def main():
    a, b = F(1, 2), F(1)
    matched = crossed = 0
    for n in range(1, 5):
        words, aliases = code(n, 6, 350)
        starts = forward(n, 6, 350)
        assert {x: v[:2] for x, v in words.items()} == starts
        matched += len(starts)
        crossed += aliases
        for s, t in product((2, 3), (F(1), F(4, 5)**n)):
            lhs = rhs = 0
            for u, y, z in words.values():
                scale = F(3**n, 2**u)
                low, high = ((y + r*t - z)/scale for r in (a, b))
                assert low >= 1 and high > low
                lhs += F(1, 2**u) * (low**(1-s) - high**(1-s))
            lhs *= 3**n/((s-1)*(b-a)*t)
            for x, (u, _) in starts.items():
                h = F(2**u, 3**n)*t
                l, r = x+a*h, x+b*h
                rhs += 1/(l*r) if s == 2 else (l+r)/(2*(l*r)**2)
            assert lhs == rhs
    assert crossed > 0
    print(f"PASS {matched} matched starts, {crossed} nonminimal lifts, 16 equalities")


if __name__ == "__main__":
    main()
