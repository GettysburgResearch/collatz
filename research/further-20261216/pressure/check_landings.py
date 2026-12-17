"""Integer and finite Fourier checks for GRADES and LANDINGS.

Only Python's standard library is needed. No asymptotic is tested.
"""
from cmath import exp, pi
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import comb


def dyadic(q):
    """Circle argument after removing the trit fractional part."""
    q = F(q)
    d = q.denominator
    b = d & -d
    return F((q.numerator * pow(d//b, -1, b)) % b, b)


def numerators(n, k):
    for places in combinations(range(n), k):
        yield sum((1 << i) * 3**(k-1-j) for j, i in enumerate(places))


def phase_test():
    cases = 0
    for n in range(2, 12):
        M = 2**n
        for k in range(1, n+1):
            inv = pow(3, -k, M)
            ds = list(numerators(n, k))
            for xi, a in product([F(0), F(1, 2), F(3, 4)],
                                 [F(-1), F(0), F(1, 3), F(-2, 3**k)]):
                u = M*xi + 3**k*a
                assert u.denominator == 1
                v = (int(u) * inv) % M
                for h in [0, 1, -5, 3**k+7, M*3**k]:
                    # Fourier inversion phase in (8).
                    assert (F(v*h, M) - dyadic(h*xi/3**k)
                            - dyadic(h*a/M)) % 1 == 0
                for d in ds:
                    x = (-inv*d) % M
                    # Identity (3) including the dyadic start character.
                    assert (-F(v*d, M)-x*xi+dyadic(a*d/M)) % 1 == 0
                    cases += 1
    print(cases, "dyadic and trit phase decompositions")


def moment(n, k, z, power=4):
    a = list(numerators(n, k))
    m = 1 << n
    return sum(abs(sum(exp(-2j*pi*((d*(v+z)/m) % 1)) for d in a)
                   /len(a))**power for v in range(m))


def finite_test():
    cases = 0
    for n in range(1, 9):
        m = 1 << n
        for k in range(n+1):
            a = list(numerators(n, k))
            assert len(set(x % m for x in a)) == comb(n, k)
            sums = Counter(x+y for x in a for y in a)
            folded = Counter()
            for x, c in sums.items():
                folded[x % m] += c
            exact = m*sum(x*x for x in sums.values()) / len(a)**4
            mod = m*sum(x*x for x in folded.values()) / len(a)**4
            assert abs(moment(n, k, 0)-mod) < 1e-9
            # More points than the largest possible nonzero carry, so
            # this average selects exact equality by orthogonality.
            size = 1 + 2*max(a)//m
            values = [moment(n, k, l/size) for l in range(size)]
            assert abs(sum(values)/size-exact) < 1e-9
            assert max(values) <= mod + 1e-9
            cases += len(values)
    print(cases, "shifted fourth moments and ordinary equal-sum checks")


def sixth_test():
    cases = 0
    for n in range(2, 11):
        m = 1 << n
        k = (n+1)//3
        a = list(numerators(n, k))
        pairs = Counter(x+y for x in a for y in a)
        triples = Counter()
        for s, c in pairs.items():
            for z in a:
                triples[s+z] += c
        # Test (2) before taking the limit, with six words and nonzero h.
        size = 2 + 3*max(a)//m
        for h in (0, 1, -7, m//3, m-1):
            exact = m*sum(c*triples[s-h] for s, c in triples.items())/len(a)**6
            estimate = 0j
            for i in range(size*m):
                w = sum(exp(-2j*pi*((i*d) % (size*m))/(size*m)) for d in a)
                estimate += abs(w/len(a))**6*exp(2j*pi*i*h/(size*m))
            assert abs(estimate/size - exact) < 1e-8
            cases += 1
    print(cases, "signed six-word counts and Fourier inversion checks")


if __name__ == "__main__":
    phase_test()
    finite_test()
    sixth_test()
