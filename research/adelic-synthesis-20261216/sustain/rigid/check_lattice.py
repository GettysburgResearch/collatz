"""Checks for LATTICE.md using exact arithmetic. Run Python 3 without -O."""
from fractions import Fraction
from itertools import product
from math import prod


def order(x, p):
    assert x
    x = Fraction(x)
    n, d = abs(x.numerator), x.denominator
    a = 0
    while n % p == 0:
        a += 1
        n //= p
    while d % p == 0:
        a -= 1
        d //= p
    return a


def determinant(columns):
    size = len(columns)
    a = [list(col) for col in columns]
    det = 1
    for i in range(size):
        pivot = next(j for j in range(i, size) if a[j][i])
        if i != pivot:
            a[i], a[pivot] = a[pivot], a[i]
            det = -det
        det *= a[i][i]
        for j in range(i + 1, size):
            r = a[j][i] / a[i][i]
            for h in range(i, size):
                a[j][h] -= r * a[i][h]
    return det


def ell(i, k):
    return sum(min(i, j) for j in range(1, k + 1))


def orbit(x, n):
    xlist, s, h = [x], [0], [Fraction(x)]
    for i in range(n):
        t = 3 * xlist[-1] + 1
        e = order(t, 2)
        xlist.append(t >> e)
        s.append(s[-1] + e)
        h.append(Fraction(xlist[-1] * 2**s[-1], 3**(i + 1)))
    return xlist, s, h


def check(start, n, k):
    x, s, h = orbit(start, n + k + 1)
    v = [tuple(y**j for j in range(1, k + 1)) for y in h]
    u = [[a - b for a, b in zip(v[i], v[i-1])] for i in range(1, len(v))]
    for i, col in enumerate(u, 1):
        for j, z in enumerate(col, 1):
            assert order(z, 2) == j * s[i-1]
            assert order(z, 3) == -j * i
        r = min(k - 1, i - 1)
        sigma = k*i - ell(i, k)
        assert sigma >= sum(range(i-r, i))
        values = [3**sigma * y**(k-r) * prod(y-h[j] for j in range(i-r, i))
                  for y in h[:i+1]]
        assert all(z.denominator == 1 for z in values[:-1])
        assert order(values[-1], 3) == -ell(i, k)
    total = k * (k + 1) // 2
    c = k * (k*k - 1) // 6
    ternary_index = sum(ell(i, k) for i in range(1, n+1))
    assert ternary_index == total*n-c
    assert order(determinant(v[n-k+1:n+1]), 3) == -ternary_index
    binary_index = sum((k-j)*s[n+j] for j in range(k))
    assert order(determinant(v[n:n+k]), 2) == binary_index
    assert order(determinant(u[n:n+k]), 2) == binary_index
    for j in range(n, n+k):
        y = h[-1]
        coefficient = y / h[j] * prod((y-h[i])/(h[j]-h[i])
                                      for i in range(n, n+k) if i != j)
        assert order(coefficient, 2) >= 0
    offset = binary_index - total * s[n]
    volume = Fraction(2**binary_index, 3**ternary_index)
    volume *= Fraction(3**n, 2**s[n])**total
    assert volume == 3**c * 2**offset
    for j in range(1, k+1):
        assert v[n][j-1] * Fraction(3**n, 2**s[n])**j == x[n]**j


def residues(start, n, k):
    h = orbit(start, n)[2]
    period = 3**(n*k)
    cols = [[int(period * (h[i]**j - h[i-1]**j)) % period
             for j in range(1, k+1)] for i in range(1, n+1)]
    ranges = [range(3**ell(i, k)) for i in range(1, n+1)]
    seen = set()
    for digits in product(*ranges):
        z = tuple(sum(x*d for x, d in zip(col, digits)) % period
                  for col in zip(*cols))
        assert z not in seen
        seen.add(z)
    return len(seen)


if __name__ == "__main__":
    count = 0
    for x0 in range(1, 80, 2):
        for k in range(1, 6):
            for n in (k, k + 3):
                check(x0, n, k)
                count += 1
    size = sum(residues(x0, n, k) for x0 in (3, 19, 27)
               for n, k in ((7, 1), (3, 2), (2, 3)))
    print("PASS", count, "lattice checks,", size, "distinct representatives")
