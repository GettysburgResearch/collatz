"""Exact finite certificate and replay for ALIGNMENT.md.

Standard Python only. Run from the directory containing check_transform.py.
"""
from collections import Counter
from fractions import Fraction as Q
from math import comb

from check_transform import advance, require


def mass():
    # Each key in seen specifies a congruence m mod 2**length.
    # Distinct minimal congruences are disjoint.
    seen = set()
    level = {1: 0}
    primitive = 0
    beta = Q(0)
    covered = Q(0)
    for j in range(1, 34):
        level = advance(level)
        for m, r in level.items():
            if m % 2 == 0:
                continue
            if any((l, m % (1 << l)) in seen for l in range(3, j)):
                continue
            require(r >= 1 and j >= 2 and m < 2**j, (j, m, r))
            primitive += 1
            seen.add((j+r, m))
            if r >= 2:
                beta += Q(1, 2**j)
            covered += Q(1, 2**(j+r-1))
    require(beta < Q(95, 1000), beta)
    require(Q(2798, 10000) < covered < Q(2799, 10000), covered)
    print("primitive words", primitive, "beta prefix", beta,
          "covered prefix", covered)

    c = Counter(r for m, r in level.items() if m % 3)
    odd = [Q(1)]
    for t in range(1, 121):
        odd.append(odd[-1] * (Q(2, 3) + Q(1, 9*t+3)))
    remainder = Q(0)
    for i in range(1, 301):
        h, cutoff = (i-1)//2, 20 + i//3
        low = sum(count * comb(h+cutoff-1-r, h+1)
                  for r, count in c.items() if r+1 < cutoff)
        remainder += Q(1+low, 2**(33+i)) + odd[cutoff]/2
    tail = Q(9, 4)*Q(47, 50)**334 / (1-Q(47, 50))
    require(remainder + tail < Q(4, 1000), (remainder, tail))
    require(beta + remainder + tail < Q(99, 1000), beta)
    missed = Q(4, 1000)/64 + Q(5, 2)*sum(
        Q(comb(34+r, r), 2**(33+r)) for r in range(1, 7))
    require(missed < Q(1, 10000), missed)
    print("excluded weight below", Q(4, 1000),
          "remaining operator weight below", Q(99, 1000))


def replay():
    # No assumption about actual positive labels. Verify factorization
    # by grade and contributor, plus equality of the two T endpoints.
    top = 2**17
    rows = [[] for _ in range(top+1)]
    level = {1: 0}
    for j in range(top.bit_length()):
        if j:
            level = advance(level)
        for m, r in level.items():
            if m % 2 == 0:
                continue
            offset = (m-1)//2
            for d in range(1, ((top+offset) >> j)+1):
                rows[(d << j)-offset].append((j, m, r, d))

    def run(x, steps):
        for _ in range(steps):
            x = x//2 if x % 2 == 0 else (3*x+1)//2
        return x

    matched, exceptional = 0, []
    for n in range(1, top+1):
        terms = rows[n]
        require(terms[0] == (0, 1, 0, n), n)
        require(len(terms) == len({t[0] for t in terms}), n)
        for idx, (j, m, r, d) in enumerate(terms[1:], 1):
            if 2*d % (1 << r):
                continue
            matched += 1
            require(run(2*n-1, j+r) == run(2*d-1, r), (n, j, m, d))
            expected = [(j+k, m+((u-1) << j), e)
                        for k, u, _, e in rows[d]]
            actual = [(k, u, e) for k, u, _, e in terms[idx:]]
            require(expected == actual, (n, j, m, d))
            if (idx > 1 and len(exceptional) < 2 and
                    all(2*v % (1 << q) for _, _, q, v in terms[1:idx])):
                exceptional.append((n, terms, idx))
        if n % 4 == 3:
            require(terms[1] == (2, 3, 1, (n+1)//4), n)
    require(rows[253] == [(0, 1, 0, 253)], rows[253])
    require(rows[8089] == [(0, 1, 0, 8089), (5, 15, 2, 253),
                           (10, 207, 4, 8)], rows[8089])
    print("matched terms", matched, "up to", top)
    print("first matches after an earlier term", exceptional)


if __name__ == "__main__":
    mass()
    replay()
