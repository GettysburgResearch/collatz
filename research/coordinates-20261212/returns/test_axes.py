"""Independent exact checks for the per-letter fourth moments in AXES.md."""

from collections import Counter
from fractions import Fraction as F


def fourth(a, v, weights):
    """Convolve one copy with itself twice on the full product residue group."""
    modulus, residues = {
        2: (3, (-1, 1)),
        3: (9, (-5, -3, -2, 2, 3, 5)),
    }[a]
    zero = (0,) * len(weights)
    single = {zero: v}
    for j, weight in enumerate(weights):
        for d in residues:
            key = tuple((d % modulus if i == j else 0) for i in range(len(weights)))
            assert key not in single
            single[key] = weight
    pairs = Counter()
    for x in single:
        for y in single:
            pairs[tuple((i + j) % modulus for i, j in zip(x, y))] += single[x] * single[y]
    value = sum(u * u for u in pairs.values())
    m2, m3, m4 = {2: (2, 2, 6), 3: (6, 20, 154)}[a]
    s2, s3, s4 = [sum(w**d for w in weights) for d in [2, 3, 4]]
    expected = (v**4 + 6*v**2*m2*s2 + 4*v*m3*s3
                + m4*s4 + 3*m2**2*(s2**2 - s4))
    assert value == expected
    return value


def check(a, z, v, rows, bound):
    z, v = F(z, 1000), F(v, 1000)
    assert z**28 >= a**39 and v**1000 < 2**bound
    product = F(1)
    old = [F(1)]
    for i, row in enumerate(rows, 1):
        new = [F(r, 1000) for r in row]
        assert len(old) == len(new) == i
        moment = fourth(a, z, [x*x/y for x, y in zip(old, new)])
        product *= moment ** (2**(3-i))
        old = new + [F(1)]
    product *= fourth(a, v, old)
    assert z**32 * product < v**64


def main():
    assert __debug__, 'enable Python assertions'
    check(2, 2626, 3215, [[1305], [1639, 1251], [2001, 1523, 1216]], 1685)
    check(3, 4620, 5746, [[1313], [1661, 1265], [2047, 1559, 1232]], 2523)
    assert 2**15849 < 3**10000 and 3**200 < 2**317
    assert 7*(1700*1685 + 4151*2523) < 393*15849*15
    print('Eight full product-group moments and both margins passed.')


if __name__ == '__main__':
    main()
