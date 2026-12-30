"""Finite identities in Complexity.md. No limiting assertion tested."""

from collections import Counter
from itertools import combinations
from math import comb


def numerator(es):
    b = 0
    for e in es:
        b = 3*b+(1 << e)
    return b


def zero_date(b, g):
    # x=-b/3^g. Verify each odd exponent in its forward history.
    x, d = -b, 3**g
    date = 0
    exponents = []
    while x:
        assert date < 128
        if x & 1:
            exponents.append(date)
            x = (3*x+d)//2
        else:
            x //= 2
        date += 1
    return tuple(exponents)


def decode(diff, k):
    left, right = [], []
    while diff:
        e = (diff & -diff).bit_length()-1
        residue = (diff >> e) % 8
        positive = residue in (1, 3)
        row = left if positive else right
        coefficient = (1 if positive else -1)*3**(k-len(row)-1)
        assert coefficient % 8 == residue
        diff -= coefficient << e
        row.append(e)
    assert len(left) == len(right) == k
    return tuple(left), tuple(right)


def all_zero(t):
    for g in (1, 2, 3, 4):
        limit = 3**g << t
        L = (limit-1).bit_length()
        bound = comb((L+g)//2, g)
        counts = Counter()
        for es in combinations(range(L), g):
            b = numerator(es)
            if b < limit:
                assert zero_date(b, g) == es
                counts[b % (3**g)] += 1
        assert max(counts.values()) <= bound
        print("grade", g, "counts", sum(counts.values()),
              "largest residue class", max(counts.values()), "bound", bound)


def differences(k, width):
    residues, seen = Counter(), set()
    power = 3**k
    for small in combinations(range(width-2*(2*k-1)), 2*k):
        es = tuple(v+2*i for i, v in enumerate(small))
        for left in combinations(es, k):
            right = tuple(v for v in es if v not in left)
            d = numerator(left)-numerator(right)
            assert d not in seen and d
            assert decode(d, k) == (left, right)
            seen.add(d)
            residues[d % power] += 1
    print("block", (k, width), "distinct signed distances", len(seen),
          "residue minimum", min(residues[i] for i in range(power)))


if __name__ == "__main__":
    all_zero(10)
    differences(2, 20)
    differences(3, 24)

    # Exact coefficient check in Complexity §4.
    k, r = 19, 4096
    period = 2 * 3**(k-1)
    length = r * (period+2)
    assert length == 3173748654080 and 8*length < 2**45
    left = 3*comb(r, 2*k)*comb(2*k, k)*(period*50*k)**(2*k)
    right = 4*3**k*(68*(length+4*k))**(2*k)
    assert 8*left > 9*right and 9**8 > 2*8**8
    print("k", k, "r", r, "length", length, "gain > 9/8")
