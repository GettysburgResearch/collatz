"""Exact finite tests for the additional trit lift in LOCAL_WINDOW."""
from fractions import Fraction
from itertools import product


def check_lifts():
    count = 0
    for h, g, D in product(range(1, 5), range(5), range(5)):
        for b in range(2**h):
            for c in (-7, 0, 5):
                d = 3**D
                residues = {}
                for w in range(-d, 0):
                    B = 2**h*w+b
                    p = 3**g*w+c
                    residues[B % d] = p % (d*3**g)
                    assert (2**h*((p-c)//3**g)+b) % d == B % d
                    count += 1
                assert set(residues) == set(range(d))
                assert set(residues.values()) == set(range(c % 3**g, 3**(g+D), 3**g))
    return count


def check_scales():
    count = 0
    for j in range(3, 12):
        for H in range(1, j):
            i = j-H
            for k in range(1, j+1):
                L = Fraction(2**j, 3**k)
                for g0 in range(min(i+1, k)):
                    D = k-g0
                    for x in (-271, -1, 0, 1, 593):
                        B = x//L
                        theta = x/L-B
                        X = Fraction(x*3**g0, 2**i)
                        assert X/2**H == (B+theta)/3**D
                        assert (X/2**H) % 1 == (B % 3**D+theta)/3**D
                        count += 1
                    for h, d, q0 in ((4, 7, 3), (3, 5, 1)):
                        for g in range(h+2):
                            R = Fraction(2**(j+h+d), 3**(k+g+q0))
                            Rp = Fraction(2**d, 3**q0)
                            assert L*Rp/(R*3**(g+D)) == Fraction(1, 2**h * 3**D)
    return count


if __name__ == "__main__":
    print("independent lifts", check_lifts(), "cell phases", check_scales())

