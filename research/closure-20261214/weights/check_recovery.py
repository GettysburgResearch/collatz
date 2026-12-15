"""Finite rational checks of the formulas in RECOVERY."""

from fractions import Fraction as F
from itertools import product
from collections import defaultdict


def intercept(word):
    q = 0
    d = 0
    for bit in word:
        d = 2*d + bit*3**q
        q += bit
    return F(d, 2**len(word)), q, d


def trits(x, k):
    mod = 3**k
    return x.numerator * pow(x.denominator, -1, mod) % mod


def representative_check(n, M, K, guard):
    cells = defaultdict(list)
    for bits in product(range(2), repeat=n+3):
        t, q, d = intercept(bits[:n])
        if not (q+guard <= K and 2**(n+guard) <= 2**M * 3**q):
            continue
        tail = intercept(bits[n:])[0]
        value = intercept(bits)[0]
        assert value == t + F(3**q, 2**n)*tail
        key = (int(value*2**M), trits(value, K))
        cells[key].append((q, d, tail, bits[:n]))
    for group in cells.values():
        for q1, d1, y1, x1 in group:
            for q2, d2, y2, x2 in group:
                if q2 < q1:
                    continue
                delta = q2-q1
                shift = F(d2-d1, 3**q1)
                assert shift.denominator == 1
                error = y1-3**delta*y2-shift
                assert abs(error)*2**guard <= 1
                assert trits(error, delta+guard) == 0
                if delta == shift == 0:
                    assert x1 == x2


def check_posterior(n, depth):
    # Finite input of n bits followed by independent Haar trits.
    weights = defaultdict(F)
    terms = []
    for w in product(range(2), repeat=n):
        t, q, _ = intercept(w)
        prob = F(2**(n-q), 3**n)
        for z in range(3**depth):
            if trits(t, q) != z % 3**q:
                continue
            p = prob*3**q
            weights[z] += p
            terms.append((z, p))
    assert sum(weights.values()) == 3**depth
    assert sum(p/weights[z] for z, p in terms) == len(weights)


def main():
    for n in range(1, 6):
        check_posterior(n, n)
        for g in range(3):
            for M in range(n+g+1):
                representative_check(n, M, n+g, g)
    print("checked trit posteriors and guarded prefix identities through length 5")


if __name__ == "__main__":
    main()

