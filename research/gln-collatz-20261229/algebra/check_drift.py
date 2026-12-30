"""Finite checks of elementary arithmetic in Colours, Predecessors and Drift."""

from collections import Counter
from fractions import Fraction
from itertools import product

from check_isolation import step


def centered(x, q):
    return (x+q//2) % q - q//2


def valuation_two(x):
    assert x
    return (x & -x).bit_length()-1


def test_colours():
    checks = 0
    for m in range(5, 12):
        Q = 3**m
        for k in range(1, Q//100+1):
            if k % 3 == 0:
                continue
            for sign in (-1, 1):
                z = sign*k
                stop = max(2, valuation_two(k)+1)
                for b in range(2, stop+1):
                    M = Q//9
                    fresh = centered(z*pow(2, -b, M), M)
                    if b == stop:
                        assert 100*abs(fresh) > M
                    else:
                        assert fresh*2**b == z
                    checks += 1
    # Check the exact residue change under each B=3 split.
    for n in range(2, 8):
        Q = 3**(n+1)
        for i in range(n//2):
            for g in product((1, 2, 3), repeat=n-2):
                x = g[:2*i]+(1, 2)+g[2*i:]
                y = g[:2*i]+(2, 1)+g[2*i:]
                def residue(word):
                    return sum(3**j*pow(2, -sum(word[:j+1]), Q)
                               for j in range(n)) % Q
                diff = 3**(2*i)*pow(2, -sum(g[:2*i])-2, Q)
                assert (residue(x)-residue(y)-diff) % Q == 0
    print("Black transitions", checks, "and B=3 split changes through n=7")


def inverse(y, g):
    a = (2**g)*y-1
    return a//3 if a % 3 == 0 else None


def test_barrier():
    # Finite alphabet check only. This does not evaluate an infinite row.
    total = 0
    for m in range(1, 5):
        count = 0
        weight = Counter()
        for gaps in product(range(1, 6), repeat=m):
            if any(5*sum(gaps[:i]) < 9*i for i in range(1, m+1)):
                continue
            s = sum(gaps)
            Z = sum(Fraction(3**j, 2**sum(gaps[:j+1])) for j in range(m))
            start = (Z.numerator*pow(Z.denominator, -1, 3**m)) % (3**m)
            y = start if start % 2 else start+3**m
            x = y
            for g in gaps:
                x = inverse(x, g)
                assert x is not None and x > 0 and x % 2
            assert x == Fraction(2**s, 3**m)*(y-Z)
            for g in reversed(gaps):
                assert valuation_two(3*x+1) == g
                x = (3*x+1)//2**g
            assert x == y
            weight[start] += Fraction(3**m, 2**s)
            total += 1
            count += 2**(5*m-s)
        assert sum(weight.values()) == Fraction(count*3**m, 2**(5*m))
    print("Barrier rows with m<=4 and gaps<=5,", total, "legal residue checks")


def test_drift():
    count = 0
    for a, b, d, c in [(0, 1, 1, 2), (1, -3, 2, 4), (1, 3, 2, -1)]:
        h = d-a
        e = next(j for j in range(2*3**(d-1))
                 if (-pow(2, -j, 3**d)-c) % 3**d == 0)
        block = d+e
        for low in ((0, 0), (1, -3)):
            for z in range(-8, 9):
                high = (low[0]+block+h, z)
                drift = 0
                for word in product((0, 1), repeat=block):
                    A, B = low, high
                    odd = []
                    for bit in word:
                        A = step(A, bit)
                        prev = B
                        B = step(B, bit)
                        odd.append(B[0]-prev[0])
                    oldgap = high[0]-low[0]
                    newgap = B[0]-A[0]
                    assert newgap >= h
                    drift += 2*(newgap-oldgap)
                    if odd == [1]*d+[0]*e:
                        assert (B[1]-c) % 3**d == 0
                        for m in (0, 2, 17):
                            Y = 3**B[0]*m+B[1]
                            p = (Y-c)//3**d
                            V = 3**(B[0]-h)*m+(B[1]-c)//3**h+b
                            assert Y == 3**d*p+c and V == 3**a*p+b
                        drift -= h
                        count += 1
                assert drift == -h
    print("Artificial extra rule, expected gap change on", count, "charts")


if __name__ == "__main__":
    test_colours()
    test_barrier()
    test_drift()
