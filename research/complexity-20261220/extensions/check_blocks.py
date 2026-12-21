"""Finite checks for BLOCKS.md. Does not assume nonconvergent positive sources."""
from fractions import Fraction
from itertools import accumulate, combinations, product
from math import gcd, lcm, prod

from check_denominators import prime_layers, rank, step

if not __debug__:
    raise RuntimeError("Run without -O so the checks are active")


def strip(a, b):
    n = len(a)-1
    nw = n + max(abs(n*z-i*a[-1]) for row in (a, b) for i, z in enumerate(row))
    counters = {}
    for i, ai in enumerate(a):
        for j, bj in enumerate(b):
            counters.setdefault(j-i, set()).add(bj-ai)
    s = sum(1+max(c)-min(c) for c in counters.values())
    count = sum(len(c) for c in counters.values())
    assert nw <= 33*s and 2*count >= s
    assert 66*count >= nw
    return nw, count


def increment_test():
    total = 0
    for n in range(1, 5):
        rows = [(0, *accumulate(v)) for v in product(range(3), repeat=n)]
        for a, b in product(rows, repeat=2):
            strip(a, b)
            total += 1
    return total


def diff(u, v):
    return (1 << u)*3**max(-v, 0) - 3**max(v, 0)


def trial(x, n):
    pos, odds = [x], [0]
    for _ in range(10*n):
        odds.append(odds[-1]+(pos[-1] & 1))
        pos.append(step(pos[-1]))
    starts, ends = range(2*n, 4*n+1, 2), range(8*n, 10*n+1, 2)
    a = [odds[s]-odds[starts[0]] for s in starts]
    b = [odds[e]-odds[ends[0]] for e in ends]
    nw, count = strip(a, b)
    originals, den = set(), {}
    for s, e in product(starts, ends):
        t, q = e-s, odds[e]-odds[s]
        originals.add((t, q))
        raw = (1 << t)-3**q
        z = Fraction((pos[e] << t)-3**q*pos[s], raw)
        d, u = z.denominator, z.numerator
        assert d == abs(raw)//gcd(raw, pos[e]-pos[s]) and gcd(d, 6) == 1
        for k in range(s, e):
            assert (u-pos[k]) % 2 == 0
            u = step(u, d)
        assert u == z.numerator
        if pos[e] != pos[s]:
            den.setdefault((t, q), d)
    assert len(originals) == count
    if pos[2*n] in (1, 2):
        assert not den
    if pos[4*n] not in (1, 2):
        assert 198*len(den) >= nw and len(den) >= n and count-len(den) <= n+1
    slots = {}
    for pair, d in den.items():
        for key in prime_layers(d):
            slots.setdefault(key, []).append(pair)
    common = lcm(*den.values())
    assert common == prod(p for p, _ in slots)
    groups = {}
    for (p, pe), points in slots.items():
        if len(points) < 2:
            continue
        g, u, v = min((max(t-s, abs(q-r)), t-s, q-r)
                      for (s, r), (t, q) in combinations(sorted(points), 2))
        assert abs(2*n*v-a[-1]*u) <= 8*nw
        assert diff(u, v) % pe == 0
        if g <= n:
            assert len(points)*n*g*g <= (g+8*n)*(2*g*n+4*nw)
        groups[u, v] = groups.get((u, v), 1) * p
    for (u, v), weight in groups.items():
        assert 0 < abs(diff(u, v)) <= 6**max(u, abs(v))
        assert diff(u, v) % weight == 0
    primes = {p for p, _ in slots}
    rows = [[sum(r == p for r, _ in prime_layers(d)) for p in primes]
            for d in den.values()]
    r = rank(rows)
    assert common <= max(den.values(), default=1)**r
    return r, len(groups)


if __name__ == "__main__":
    print("Paired increment strings", increment_test())
    results = [trial(x, n) for n in range(1, 4) for x in range(1, 129)]
    print("Ordinary block pairs", len(results), "maximum representative rank",
          max(r for r, _ in results), "nonempty shared difference groups",
          sum(k for _, k in results))
