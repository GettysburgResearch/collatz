"""Bounded checks for REDRAW.md and MASKS.md. No limit is verified here."""

from fractions import Fraction
from itertools import combinations, product
from math import comb, erf, fsum, isclose, pi, sqrt


def order_statistic_checks():
    # l binary colors with at most one transition.
    total = 0
    for length in range(2, 9):
        for colors in product((0, 1), repeat=length):
            exceptional = False
            for i, j, k in combinations(range(length), 3):
                x, y, z = colors[i], colors[j], colors[k]
                excess = (x != y) + (y != z) - (x != z)
                assert excess == 2*(x == z != y)
                exceptional |= excess > 0
            if not exceptional:
                for r in range(1, length):
                    s = length-r
                    assert ((colors[r-1:r+1] == (1, 0))
                            + (colors[s-1:s+1] == (0, 1))) == (sum(colors) == r)
            total += 1

        # The spacing integral on the discrete law uniform on {0,1,2}.
        samples = [sorted(row) for row in product(range(3), repeat=length)]
        for r in range(1, length):
            gaps = sum(row[r]-row[r-1] for row in samples)
            assert gaps == comb(length, r) * (2**r + 2**(length-r))
    print(f"{total} color strings and discrete spacing formulas passed")


def gaussian_checks():
    n = 20000
    step = 16/n
    p = [(1+erf((i+0.5)*step/sqrt(2)))/2 for i in range(-n//2, n//2)]
    square = step * fsum(x*(1-x) for x in p)
    boolean = step * fsum(min(x, 1-x) for x in p)
    assert isclose(square, 1/sqrt(pi), abs_tol=1e-10)
    assert isclose(boolean, sqrt(2/pi), abs_tol=1e-7)
    print("normal constants passed")


def hit_five(x, n):
    for _ in range(5*n):
        if x == 5:
            return 1
        x = (3*x+1)//2 if x & 1 else x//2
    return int(x == 5)


def walsh_masks(n=7):
    size = 2**n
    truth = [hit_five(size+x, n) for x in range(size)]
    coeff = [sum((-1)**((x & b).bit_count()) * v for x, v in enumerate(truth))
             for b in range(size)]
    risks = []
    for mask in range(size):
        ones = {}
        for x, v in enumerate(truth):
            shown = x & ~mask
            ones[shown] = ones.get(shown, 0) + v
        card = 2**mask.bit_count()
        exact = Fraction(sum(q*(card-q) for q in ones.values()), card*size)
        projected = Fraction(sum(c*c for b, c in enumerate(coeff) if b & mask), size**2)
        assert exact == projected
        risks.append(exact)
    for mask, risk in enumerate(risks):
        b = mask.bit_count()
        for h in range(1, b+1):
            average = sum(value for i, value in enumerate(risks)
                          if not (i & ~mask) and i.bit_count() == h) / comb(b, h)
            energy = Fraction()
            for j, c in enumerate(coeff):
                d = (j & mask).bit_count()
                weight = 1-Fraction(comb(b-d, h), comb(b, h))
                assert weight <= Fraction(h*d, b)
                energy += weight*c*c
            assert energy/size**2 == average <= risk
    print(f"{size} masks and random submask Walsh identities passed")


if __name__ == "__main__":
    order_statistic_checks()
    gaussian_checks()
    walsh_masks()
