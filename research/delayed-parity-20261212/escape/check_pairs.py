"""Exact arithmetic and finite basis checks for PAIRS.md and PAIR_BASIS.md."""

from fractions import Fraction as F
from itertools import product

from check_rotations import log_interval


def require(condition):
    if not condition:
        raise ValueError("failed pair check")


def constants():
    lo, hi = F(1584, 1000), F(1585, 1000)
    values = [1, hi, hi**2]
    for j, bound in enumerate([3398, 4459, 5597, 6884, 8302], start=3):
        values.append(F(1001, 1000) + (hi - 1) * (values[j-1] + values[j-2]))
        require(values[j] < F(bound, 1000))
        require(F(bound, 1000)**3 < lo**(2*min(j+1, 7)))
    require(hi**7 < 26)
    require(sum(hi**i for i in range(7)) < 45)
    require(6**(4**7) < 2**65536)
    l2, u2 = log_interval(2)
    l3, u3 = log_interval(3)
    g_low = F(1584962500721, 10**12)
    g_high = F(1584962500722, 10**12)
    require(lo < g_low < l3/u2 < u3/l2 < g_high < hi)
    r_low, r_high = F(1111326646350, 10**12), F(1111326646352, 10**12)
    require(r_low**2 < (g_low - 1)*(r_low + 1))
    require(r_high**2 > (g_high - 1)*(r_high + 1))
    require(log_interval(g_low)[0] / log_interval(r_high)[1] > F(43632516, 10**7))
    require(log_interval(g_high)[1] / log_interval(r_low)[0] < F(43632517, 10**7))


def det(a, b):
    return a[0]*b[1] - a[1]*b[0]


def test_basis(vectors, retained):
    """Check the exchange rule and the exact formal sum of real costs."""
    basis = []
    cost = [0] * len(vectors)
    for i, v in enumerate(vectors):
        if not retained[i]:
            continue
        cost[i] += 1
        if not basis or (len(basis) == 1 and det(vectors[basis[0]], v)):
            basis.append(i)
            continue
        if len(basis) == 1:
            j = basis[0]
            coeff = {j: -v[0], i: vectors[j][0]}
        else:
            j, k = basis
            coeff = {j: det(vectors[k], v), k: det(v, vectors[j]),
                     i: det(vectors[j], vectors[k])}
        require(coeff[i] != 0)
        require(sum(map(abs, coeff.values())) <= 6 * 3**(2*len(vectors)))
        for h in range(2):
            require(sum(b * vectors[t][h] for t, b in coeff.items()) == 0)
        earliest = min(t for t, b in coeff.items() if b)
        require(earliest < i)
        cost[earliest] -= 1
        basis.remove(earliest)
        basis.append(i)
        if len(basis) == 2:
            require(det(vectors[basis[0]], vectors[basis[1]]) != 0)
    require(cost == [int(i in basis) for i in range(len(vectors))])


def enumerate_bases(d=7):
    count = 0
    # The last mismatch direction does not affect the observed vectors.
    for choices in product((0, 1), repeat=d-1):
        vectors = [(1, -1)]
        for bit in choices:
            a, b = vectors[-1]
            vectors.append((a * 3**bit, b * 3**(1-bit)))
        for retained in product((0, 1), repeat=d):
            test_basis(vectors, retained)
            count += 1
    return count


if __name__ == "__main__":
    constants()
    print("rational bounds passed")
    print("orientation and retention patterns checked", enumerate_bases())
