"""Finite exact checks for SHORT_RECORDS.md. Python 3.11, no packages."""

from fractions import Fraction as Q
from itertools import combinations, product
from math import lcm


def det(a):
    """Small rational determinant, including the empty case."""
    a = [list(map(Q, row)) for row in a]
    v = Q(1)
    for i in range(len(a)):
        j = next((j for j in range(i, len(a)) if a[j][i]), None)
        if j is None:
            return Q(0)
        if j != i:
            a[j], a[i] = a[i], a[j]
            v *= -1
        v *= a[i][i]
        for j in range(i + 1, len(a)):
            c = a[j][i] / a[i][i]
            for k in range(i, len(a)):
                a[j][k] -= c * a[i][k]
    return v


def minor(a, rows, cols):
    return det([[a[i][j] for j in cols] for i in rows])


def mul(a, b):
    return [[sum(x*y for x, y in zip(row, col)) for col in zip(*b)]
            for row in a]


def hankel(z, r, offset=0):
    return [[z[i+j+offset] for j in range(r)] for i in range(r)]


def recurrence_test():
    minors = powers = failures = 0
    # Monic rational polynomials, ascending coefficient order.
    for p in [[Q(-3, 2), 1], [5, Q(-7, 3), 1],
              [Q(-2, 7), Q(7, 5), 3, 1],
              [-3, 2, 1, 1, 1], [2, -3, 1], [1, -2, 1]]:
        r = len(p)-1
        a = lcm(*(Q(c).denominator for c in p))
        z = [a**22 * (2+i**2) for i in range(r)]
        for _ in range(22):
            t = -sum(c*x for c, x in zip(p, z[-r:]))
            assert Q(t).denominator == 1
            z.append(int(t))
        v = hankel(z, r)
        hr = det(v)
        assert hr
        # The first recurrence failure gives a nonzero larger minor.
        for t in range(r, r+4):
            for delta in (-3, 1):
                b = z.copy()
                b[t+r] += delta
                u = t+1-r
                assert det(hankel(b, t+1)) == hr*(-1)**(u*(u-1)//2)*delta**u
                failures += 1
        ident = [[int(i == j) for j in range(r)] for i in range(r)]
        t = [[int(i == j+1) if j+1 < r else -Q(p[i])
              for j in range(r)] for i in range(r)]
        w = ident
        for n in range(1, 10):
            w = mul(w, t)
            shifted = hankel(z, r, n)
            assert mul(v, w) == shifted
            den = 1
            for k in range(r+1):
                subsets = list(combinations(range(r), k))
                for rows, cols in product(subsets, repeat=2):
                    m = minor(w, rows, cols)
                    replacement = [row[:] for row in v]
                    for i, j in zip(rows, cols):
                        for h in range(r):
                            replacement[h][i] = shifted[h][j]
                    assert det(replacement) == m*hr
                    den = lcm(den, m.denominator)
                    minors += 1
            assert int(hr) % den == den % (a**n) == 0
            resultant = a**n * det([[ident[i][j]-w[i][j]
                                     for j in range(r)] for i in range(r)])
            assert resultant.denominator == 1
            powers += 1
    return minors, powers, failures


def odd_path(x0, length):
    x = [x0]
    a = []
    for _ in range(length):
        v = 3*x[-1]+1
        b = (v & -v).bit_length()-1
        a.append(b)
        x.append(v >> b)
    return x, a


def sample_test():
    paths = columns = shared = 0
    residues = {}
    for x0 in range(1, 1024, 2):
        x, a = odd_path(x0, 40)
        g = 0
        prod = Q(1)
        for i, b in enumerate(a):
            if i % 5 == 0:
                j = i//5
                # q=5, m=8, arbitrary generous fixed lift.
                assert 24+g-8*j >= 0
                y = 2**(24+g-8*j)*x[i]
                assert y == 2**24*x0*Q(3**5, 2**8)**j*prod
                columns += 1
            for n in range(1, min(9, len(a)-i)+1):
                word = tuple(a[i:i+n])
                low = x[i] % 2**n
                if word in residues:
                    assert residues[word] == low
                    shared += 1
                residues[word] = low
            g += b
            prod *= Q(3*x[i]+1, 3*x[i])
        paths += 1
    return paths, columns, shared


if __name__ == "__main__":
    print("minors, powers, perturbed recurrences", recurrence_test())
    print("odd paths, lifted columns, shared words", sample_test())
