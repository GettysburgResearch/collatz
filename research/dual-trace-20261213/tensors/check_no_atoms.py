"""Finite exact checks for NO_ATOMS.md, Python 3.11."""

from fractions import Fraction
from itertools import combinations, product
from math import prod


def wind(i, j):
    return 2**((3**j).bit_length() - (3**i).bit_length())


def check_gaps():
    words = samples = 0
    for n in range(1, 8):
        for count in range(n):
            for middle in combinations(range(1, n), count):
                endpoints = (0,)+middle+(n,)
                steps = list(zip(endpoints, endpoints[1:]))
                denominators = [wind(i, j) for i, j in steps]
                assert prod(denominators) == wind(0, n)
                # For this partition fix alternate increments at zero.
                # At a gap use each possible defect residue once.
                allowed = [range(p) if i % 2 else [0]
                           for i, p in enumerate(denominators)]
                seen = {}
                for defects in product(*allowed):
                    correction = 0
                    P = 1
                    for (i, j), p, d in zip(steps, denominators, defects):
                        correction = correction * 3**(j-i) + P*d
                        P *= p
                    start = (-correction * pow(3**n, -1, P)) % P
                    assert start not in seen
                    seen[start] = defects
                    for x in (start-P, start, start+P):
                        z = x
                        for (i, j), p, d in zip(steps, denominators, defects):
                            val = 3**(j-i)*z + d
                            assert val % p == 0
                            z = val // p
                        assert P*z == 3**n*x + correction
                        samples += 1
                assert len(seen) == prod(map(len, allowed))
                words += 1
    return words, samples


def check_rounding():
    cases = zero = 0
    for gap in range(1, 7):
        for shift in range(6):
            p, q = wind(shift, shift+gap), 3**gap
            M = 9*(p+q)
            for a, b in product(range(-2, 3), repeat=2):
                for t in range(-4, 5):
                    x = M*p*t + a
                    start = round(Fraction(x, M))
                    for offset in (-1, 0, 1):
                        y = M*(q*t+offset) + b
                        end = round(Fraction(y, M))
                        drift = p*y-q*x
                        err = p*abs(b) + q*abs(a) + abs(drift)
                        assert M*(p*end-q*start) == drift-p*b+q*a
                        if err < M:
                            assert p*end == q*start
                            zero += 1
                        else:
                            assert offset
                        cases += 1
    assert zero*3 == cases
    return cases, zero


def check_lifts():
    n = 15
    S = 2**9
    checks = 0
    for x in range(1, 4096, 2):
        folded = Fraction(x*S, 1 << (x.bit_length()-1))
        R = folded
        for t in range(n):
            assert S <= folded < 2*S
            for r in (x/R, folded/R):
                assert r.numerator & (r.numerator-1) == 0
                assert r.denominator & (r.denominator-1) == 0
                checks += 1
            p = wind(t, t+1)
            y = 3*x+1
            R = (3*R+R/x)/p
            x = y // (y & -y)
            folded = Fraction(x*S, 1 << (x.bit_length()-1))
    return checks


if __name__ == "__main__":
    print("endpoint patterns and samples", check_gaps())
    print("rounding tests and exact short gaps", check_rounding())
    print("raw and folded dyadic ratios", check_lifts())
