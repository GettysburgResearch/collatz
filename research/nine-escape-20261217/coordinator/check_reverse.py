"""Finite parts of REVERSE. No test here establishes an infinite time statement."""
from collections import Counter, defaultdict
from itertools import product
from fractions import Fraction as F


def data(word):
    d = b = 0
    span = F(1)
    for j, e in enumerate(word):
        d = (1 + 2 * e) * d + (e << j)
        b += e
        span = max(span, F(2 << j, 3**b))
    return d, b, span


def weight(z, k):
    t = 2 * z + 1
    i = 0
    while i < k and t % 3 == 0:
        t //= 3
        i += 1
    return i


def audit(k, word, d, b):
    m = 3**k
    c = (m - 1) // 2
    inv = (m + 1) // 2
    z = initial = (d * pow((1 << len(word)) - 3**b, -1, m)) % m
    p, q, inc = Counter(), Counter(), Counter()
    for e in word:
        zz = ((1 + 2 * e) * z + e) * inv % m
        p[z] += 1
        if e:
            q[z] += 1
            inc[zz] += 1
        assert weight(2 * zz, k) - weight(z, k) == e * (z != c)
        z = zz
    assert z == initial
    assert q[c] * k <= p[c] * k <= len(word)
    flow = Counter()
    for z, v in p.items():
        a, aa = z, (2*z) % m
        for _ in range(k):
            flow[a] += v
            flow[aa] -= v
            a, aa = (3*a+1) % m, (3*aa+1) % m
    assert flow[c] == q[c] - b
    del flow[c]
    assert +flow == Counter({z: v for z, v in q.items() if z != c})
    assert min(flow.values(), default=0) >= 0
    obs = Counter()
    for z, v in flow.items():
        obs[(3*z+1)*inv % m] += v
    def errors(incoming):
        return sum(min(incoming[z], v-incoming[z]) for z, v in p.items())
    assert abs(errors(obs) - errors(inc)) <= q[c]
    if k >= 2:
        assert sum(v for z, v in p.items() if z % 9 == 8) >= 2*b-len(word)


def main():
    cycles = paths = 0
    for n in range(1, 16):
        seen = set()
        counts = defaultdict(list)
        for word in product((0, 1), repeat=n):
            d, b, span = data(word)
            assert (d, b) not in seen
            seen.add((d, b))
            a = 2**n - 3**b + 2*d
            assert a % 2 and abs(a) < 2 * 3**n
            assert F(d, 3**b) <= n * span
            counts[b, d % 3**b].append(span)
            paths += 1
            if b and n <= 10:
                for k in range(1, 8):
                    audit(k, word, d, b)
                    cycles += 1
        for spans in counts.values():
            for i, s in enumerate(sorted(spans)):
                assert i <= n * s
    print(dict(words=paths, periodic_grid_checks=cycles))


if __name__ == '__main__':
    main()
