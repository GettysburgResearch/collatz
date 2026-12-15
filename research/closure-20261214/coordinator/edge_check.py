"""Exact finite cylinder masses and first crossings in INNER / EDGE."""
from fractions import Fraction as F
from itertools import product
from math import comb


def levels(n):
    modulus = 3**(n+1)
    # Unit row with t=2, scaled denominator 4^n.
    row = [int(y % 3 != 0) for y in range(modulus)]
    full = [1]*modulus
    for k in range(1, n+1):
        def step(values, y):
            q, r = divmod(2*y-1, 3)
            return values[(2*y) % modulus]+(0 if r else 9*values[q])
        row = [step(row, y) for y in range(modulus)]
        full = [step(full, y) for y in range(modulus)]
        assert sum(full) == modulus*4**k
    direct = [0]*modulus
    first = set()
    counted = 0
    for w in product((0, 1), repeat=n):
        c = q = 0
        hit = None
        for i, e in enumerate(w, 1):
            c = c*2 + e*3**q
            q += e
            # Rational surrogate slope 3/5, upper barrier 1.
            if hit is None and 5*q > 3*i+5:
                hit = w[:i]
        residue = c*pow(2**n, -1, 3**q) % 3**q
        for y in range(residue, modulus, 3**q):
            assert (2**n*y-c) % 3**q == 0
            x = (2**n*y-c)//3**q
            if x % 3:
                direct[y] += 9**q
        if hit is not None:
            first.add(hit)
            counted += 3**q*2**(n-q)
    assert row == direct
    # Prefix stopping and fair Haar count are independent of multiplicity.
    assert F(counted, 5**n) == sum(F(3**sum(v)*2**v.count(0), 5**len(v)) for v in first)
    assert sum(comb(n,q)*3**q for q in range(n+1)) == 4**n
    print("n, minimal scaled row, distinct first hits", n, min(row[1::3]+row[2::3]), len(first))


if __name__ == "__main__":
    for n in (3, 6, 9):
        levels(n)

