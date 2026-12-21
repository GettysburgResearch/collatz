"""Small exact checks for DENOMINATORS.md. No large-scale or asymptotic test."""
from fractions import Fraction
from functools import lru_cache
from math import gcd, isqrt, lcm, prod

if not __debug__:
    raise RuntimeError("Run without -O so the checks are active")


def step(x, d=1):
    return (3*x+d)//2 if x & 1 else x//2


@lru_cache(None)
def prime_layers(d):
    # Only tiny word constants are used. Return (prime, exact prime power)
    # layers separately, so 9 contributes both (3,3) and (3,9).
    assert 1 <= d <= 3**20
    part = d
    rows = []
    for p in range(2, isqrt(d)+1):
        if part == 1:
            break
        pe = 1
        while part % p == 0:
            part //= p
            pe *= p
            rows.append((p, pe))
    if part > 1:
        rows.append((part, part))
    assert prod(p for p, _ in rows) == d
    return tuple(rows)


def rank(rows):
    basis = {}
    for row in rows:
        x = [Fraction(a) for a in row]
        for j, a in enumerate(x):
            if not a:
                continue
            if j not in basis:
                basis[j] = [z/a for z in x]
                break
            x = [z-a*u for z, u in zip(x, basis[j])]
    return len(basis)


def trial(x, n):
    for _ in range(n):
        x = step(x)
    y = x
    c = q = 0
    den, odds, slots = {}, {}, {}
    for t in range(1, 2*n+1):
        if y & 1:
            c = 3*c + (1 << (t-1))
            q += 1
        y = step(y)
        if t < n or t & 1:
            continue
        raw = (1 << t)-3**q
        z = Fraction(c, raw)
        d = z.denominator
        assert d == abs(raw)//gcd(raw, y-x)
        assert d == 1 or gcd(d, 6) == 1
        u, v = z.numerator, x
        for _ in range(t):
            assert (u-v) % 2 == 0
            u, v = step(u, d), step(v)
        assert u == z.numerator
        den[t], odds[t] = d, q
        for key in prime_layers(d):
            slots.setdefault(key, []).append(t)
    common = lcm(*den.values())
    assert common == prod(p for p, _ in slots)
    groups = {}
    for (p, pe), times in slots.items():
        if len(times) == 1:
            continue
        g, a = min((b-a, a) for a, b in zip(times, times[1:]))
        diff = odds[a+g]-odds[a]
        assert ((1 << g)-3**diff) % pe == 0
        assert len(times) <= 1+n//g
        key = g, diff
        groups[key] = groups.get(key, 1) * p
    for (g, diff), weight in groups.items():
        assert abs((1 << g)-3**diff) % weight == 0
    primes = {p for p, _ in slots}
    vectors = [[sum(r == p for r, _ in prime_layers(d)) for p in primes]
               for d in den.values()]
    r = rank(vectors)
    # Exact version of the trace estimate, using the true maximum row sum.
    assert common <= max(den.values())**r
    if x in (1, 2):
        assert r == 0 and common == 1
    return r, len(groups)


if __name__ == "__main__":
    results = [trial(x, n) for n in range(2, 11) for x in range(1, 161)]
    print("Ordinary windows", len(results), "maximum rank", max(a for a, _ in results),
          "nonempty shared gap groups", sum(b for _, b in results))
