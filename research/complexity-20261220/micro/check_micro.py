"""Finite checks for micro/README.md, KERNEL.md and TRANSFER.md.

Run with python -B micro/check_micro.py from the packet root.
These are bounded computations. They do not test an asymptotic rate.
"""

from fractions import Fraction
from itertools import product
from math import comb, cos, factorial, isclose, pi, sin, sqrt


def odd_factorial(k):
    result = 1
    for i in range(k, 0, -2):
        result *= i
    return result


def moment(r):
    assert r % 2 == 0
    return sum(Fraction(comb(r, 2*s) * factorial(s) * odd_factorial(r - 2*s - 1),
                        2**(r//2 - s)) for s in range(r//2 + 1))


def boundary(r):
    return Fraction(odd_factorial(2*r - 1), 2**(r + 1))


def critical_date(n):
    k = 0
    while 4**(k+1) <= 4**n * 3**(k+1):
        k += 1
    return k


def signed_deficit(x, k):
    d = k
    for _ in range(k):
        if x & 1:
            x = (3*x + 1) // 2
            d -= 2
        else:
            x //= 2
    return d


def check_octaves():
    # One orientation per bit-zero pair. Equal negative signed readings
    # and unequal nonpositive readings must be treated differently.
    cases = {
        6: (28, 15, 2, 59008, 52080),
        14: (67, 3279, 556, 62716024, 62642655),
        15: (72, 6471, 1281, 139668544, 141062400),
    }
    for n, expected in cases.items():
        k = critical_date(n)
        pairs = []
        for x in range(2**n, 2**(n+1), 2):
            u, v = signed_deficit(x, k), signed_deficit(x ^ 1, k)
            if u != v:
                pairs.append((max(0, u), max(0, v)))
        left = 4 * sum(d*e*(2*(d*d+e*e) + 5*d*e) for d, e in pairs)
        right = 5*k * sum(d*d + e*e for d, e in pairs)
        assert (k, len(pairs), sum(d == e for d, e in pairs), left, right) == expected
        for r in (2, 4):
            mixed = sum((d*e)**(r-1) * ((2*r+1)*d*e + r*(d*d+e*e)) for d, e in pairs)
            denominator = (2*r+1) * k**(r//2) * sum(d**r + e**r for d, e in pairs)
            ratio = moment(r) / boundary(r) * Fraction(mixed, denominator)
            if r == 2:
                assert ratio == Fraction(left, right)
            print(f"octave {n}, bit 0, r={r}, R={ratio}")


def angular_integral(function, lo, hi):
    # Polar angle in coordinates ((u+v)/sqrt(2), (v-u)/sqrt(2)).
    n = 1024
    step = (hi - lo) / n
    total = 0.0
    for i in range(n+1):
        angle = lo + i * step
        x = max(0.0, (sin(angle) - cos(angle)) / sqrt(2))
        y = max(0.0, (-sin(angle) - cos(angle)) / sqrt(2))
        weight = 1 if i in (0, n) else 4 if i % 2 else 2
        total += weight * function(x, y) * sin(angle) / 2
    return total * step / 3


def check_integrals():
    constants = [(1 - 1 / sqrt(2)) / 2]
    assert isclose(angular_integral(lambda x, y: 1, 3*pi/4, pi), constants[0])
    for r in range(1, 9):
        constants.append(float(boundary(r)) - r * constants[-1])
        assert constants[-1] > 0
        radial = odd_factorial(2*r + 1)
        same = radial * angular_integral(lambda x, y: (x*y)**r, 3*pi/4, pi)
        assert isclose(same, constants[r], rel_tol=1e-9)
        if r % 2:
            continue
        adjacent = radial * angular_integral(
            lambda x, y: (x*y)**(r-1) * (x*x + y*y), 3*pi/4, pi)
        assert isclose(adjacent, (2*r+1)*constants[r-1], rel_tol=1e-9)
        one_arm = odd_factorial(r+1) * sum(
            angular_integral(lambda x, y: x**r + y**r, lo, hi)
            for lo, hi in ((pi/4, 3*pi/4), (3*pi/4, pi)))
        assert isclose(one_arm, float(moment(r)), rel_tol=1e-9)
    assert moment(2) == Fraction(3, 2) and moment(4) == Fraction(23, 4)
    assert isclose(2*constants[1], (sqrt(2)-1)/2)
    assert isclose(moment(2)-2*constants[1], 2-1/sqrt(2))
    print("polar integrals and rational coefficients through r=8 passed")


def check_mixtures():
    delta = Fraction(1, 1600)
    count = 0
    for known in range(1, 13):
        for narrow in range(13-known):
            for narrower in range(13-known-narrow):
                p = Fraction(known, 12)
                escape = Fraction(12-known-narrow-narrower, 12)

                def mass(r):
                    return p + (narrow*delta**r + narrower*(delta/17)**r)/12

                for r in (2, 4, 6, 8):
                    mixed = mass(r-1) * mass(r+1) / mass(r)
                    assert p <= mass(r) <= mixed <= mass(r-1) <= p + delta**(r-1)*(1-p)
                # A rational relaxation of (5), using K_0 <= 3/20.
                assert mass(2)/(1-Fraction(3, 20)*escape) <= 1-Fraction(17, 20)*(1-p)
                count += 1
    print(f"{count} rational component mixtures passed")


def check_prefix_identities():
    for g, h in product(range(1, 7), repeat=2):
        for a, b, c in product((0, 1), repeat=3):
            i, j = b-a, c-b
            assert i*j <= 0
            # Complementing the tape bit complements all three parities.
            assert (g+i)*(h+j) + (g-i)*(h-j) <= 2*g*h
    for width in range(1, 66):
        for b in range(1, width+1):
            brackets = {}
            for i in range(width, 2*width+1):
                brackets[i] = {0, 3*width}
                m = 1
                while m <= width:
                    if m >= b:
                        brackets[i].update(j for j in range(0, 3*width+1, m)
                                           if m <= abs(i-j) <= 8*m)
                    m *= 2
            for i in brackets:
                for j in range(i + 8*b, 2*width+1):
                    assert any(i < k < j for k in brackets[i] & brackets[j])
    print("one-step three-arm drift and finite dyadic witnesses passed")


if __name__ == "__main__":
    check_prefix_identities()
    check_integrals()
    check_mixtures()
    check_octaves()
