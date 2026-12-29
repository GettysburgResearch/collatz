"""Finite identities in Columns and Drift. No asymptotic estimates are tested."""
from fractions import Fraction
from collections import Counter
from itertools import product


def shortcuts(t):
    # 2^h T^h x = a_h x + c_h along a supplied word.
    for w in product((0, 1), repeat=t):
        a, c = 1, 0
        rows = []
        for h, odd in enumerate(w):
            rows.append((a, c))
            if odd:
                a, c = 3*a, 3*c + 2**h
        yield rows


def triangular():
    cases = 0
    for t in range(1, 9):
        for rows in shortcuts(t):
            for j in (0, 1, 5, 13):
                for r, d in [(0, 1), (1, 2), (33, 43)]:
                    # v=(m+r/d)/2^t. Includes exact floor boundaries.
                    out = Counter()
                    for m in range(2**t):
                        key = 0
                        for h, (a, c) in enumerate(rows):
                            num = (a*(m*d+r) << j) + c*d
                            bit = (num // (d << (h+j))) % 2
                            key |= bit << h
                        out[key] += 1
                        cases += 1
                    assert len(out) == 2**t and max(out.values()) == 1
    return cases


def separation():
    cases = 0
    for n in range(1, 7):
        for increments in product((-1, 0, 1), repeat=n-1):
            p = [15]
            for d in increments:
                p.append(p[-1]+d)
            for phase in (1, Fraction(3, 2)):
                b = [(int(phase*3**h)).bit_length()-1 for h in range(n)]
                coeff = [3**h << (p[h]-b[h]) for h in range(n)]
                sums = {0}
                for a in coeff:
                    sums = {s+t*a for s in sums for t in (-1, 0, 1)}
                assert len(sums) == 3**n
                cases += len(sums)
    return cases

def residual():
    cases = 0
    for start in range(1, 300, 2):
        x, scale = start, Fraction(1)
        m = Fraction(x, 1 << (x.bit_length()-1))
        j = 17
        for h in range(50):
            p = max(0, x.bit_length()-1-(h % 3))
            V = (1 << p)*m*(scale-1)/2**j
            fac = Fraction(3*x+1, 3*x)
            y = 3*x+1
            y //= y & -y
            q = max(0, y.bit_length()-1-((h+1) % 3))
            U = (1 << q)*m*(scale*fac-1)/2**j
            assert 0 < U*Fraction(1 << p, 1 << q) - V <= 2*scale/(3*2**j)
            scale *= fac
            x = y
            cases += 1
    return cases


if __name__ == "__main__":
    print("Word evaluations", triangular())
    print("Separated sums", separation())
    print("Residual transitions", residual())
