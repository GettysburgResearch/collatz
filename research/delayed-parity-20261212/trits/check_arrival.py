"""The cubic gap potential and nearest-neighbor tests for CAPACITY."""

from collections import defaultdict
from itertools import product


def require(ok):
    if not ok:
        raise AssertionError("arrival capacity check failed")


def cube():
    checks = 0
    for d in range(20):
        law = {d: 1}
        for t in range(30):
            total = sum(w * x**3 for x, w in law.items())
            require(2*total == 4**t * (2*d**3 + 3*t*d))
            moved = defaultdict(int)
            for x, count in law.items():
                for a, b in product((0, 1), repeat=2):
                    moved[x + (a-b if x else 0)] += count
            law = moved
            checks += 1
    return checks


def arm(z, d, b, n):
    x = b + pow(3, d, 2**n)*z
    real, q = b, d
    out = []
    for j in range(n):
        bit = x & 1
        x = (3**bit*x+bit)//2
        real = 3**bit*real + bit * 2**j
        q += bit
        out.append((q, real))
    return out


def nearest():
    checks = 0
    n, t = 10, 5
    for z in range(2**n):
        for a in (1, 7, 56):
            c = arm(z, 0, a, n)
            candidates = [arm(z, d, -1, n) for d in range(-4, 5)]
            p = c[t-1][0]
            if not min(v[t-1][0] for v in candidates) <= p <= max(v[t-1][0] for v in candidates):
                continue
            low = max((v for v in candidates if v[t-1][0] <= p),
                      key=lambda v: v[t-1][0])
            high = min((v for v in candidates if v[t-1][0] >= p),
                       key=lambda v: v[t-1][0])
            # Keep only prefixes obeying the order and ending tie rules.
            triples = [(v[t-1][0], v[-1][0], v[-1][1]) for v in candidates+[c]]
            if any((i <= j and x > y) or ((i == j or x == y) and u != v)
                   for i, x, u in triples for j, y, v in triples):
                continue
            p = c[-1][0]
            left = p - max(v[-1][0] for v in candidates if v[-1][0] <= p)
            right = min(v[-1][0] for v in candidates if v[-1][0] >= p) - p
            x, y = low[-1][0], high[-1][0]
            require(3*left*right*(left+right) ==
                    abs(x-y)**3 - abs(p-x)**3 - abs(y-p)**3)
            require(any(v[-1] == c[-1] for v in candidates)
                    == (low[-1] == c[-1] or high[-1] == c[-1]))
            checks += 1
    return checks


if __name__ == "__main__":
    print("arrival cube moments", cube(), "ordered comparisons", nearest())
