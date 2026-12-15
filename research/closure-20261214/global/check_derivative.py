"""Exact finite checks for DERIVATIVE.md, independent of asymptotic inputs."""
from collections import Counter
from fractions import Fraction as F
from math import comb


def msum(*measures):
    out = Counter()
    for sign, measure in measures:
        for x, mass in measure.items():
            out[x] += sign*mass
    return out


def finite_rows(a, d):
    # Use a separate test density for every r on a common fine grid.
    data = {}
    for r in range(1, d+2):
        data[r] = [(F(2*t+1, 2*3**d), (t*t+23*t+r*r) % 29)
                   for t in range(2*3**d)] if r <= d else []
    totals, expected = Counter(), Counter()
    for r in range(1, d+1):
        def distribution(level, row):
            result = Counter()
            for t, mass in data[row]:
                numerator = a+int(t*3**level)+1
                result[F(numerator, 3**level)] += mass
            return result
        ur = Counter()
        for t, mass in data[r]:
            b = 1+int(t*3**r)
            ur[b] += mass
            totals[F(a+b, 3**r)] += (3*((a+b) % 3 == 0)-1)*mass
        er = Counter()
        for b, mass in ur.items():
            if (a+b) % 3 == 0:
                er[F(a+b, 3**r)] += 3*mass
            er[F(a+(b+2)//3, 3**(r-1))] -= mass
        expected = msum((1, expected), (1, er),
                        (-1, distribution(r, r)), (1, distribution(r, r+1)))
        if r == 1:
            expected = msum((1, expected), (1, distribution(0, 1)))
    assert totals == expected


def binomial_differences(d):
    row = [comb(2*d, d-r) for r in range(d+1)] + [0]
    diffs = [x-y for x, y in zip(row[1:], row[2:])]
    assert min(diffs) >= 0
    assert sum(diffs) == row[1]
    # Telescoping tested on arbitrary nonconstant sequence of grid masses.
    terms = [(r**3-4*r+61) % 53 for r in range(d+1)]
    assert (sum(row[r]*(terms[r-1]-terms[r]) for r in range(1, d+1))
            == row[1]*terms[0]-sum(x*y for x, y in zip(diffs, terms[1:])))


if __name__ == "__main__":
    for depth in range(1, 6):
        for offset in (0, 1, 2, 3, 41):
            finite_rows(offset, depth)
    for depth in range(1, 100):
        binomial_differences(depth)
    print("Finite translated trit measures and count boundaries passed.")

