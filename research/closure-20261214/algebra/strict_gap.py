"""Numerical and finite checks for STRICT_GAP. Python 3.11+."""

from fractions import Fraction as F
from itertools import product

from twin import dyadic_numerator


def constants():
    assert 3**6309 < 2**10000 < 3**6310
    kmin, kmax, p = F(6309, 10000), F(631, 1000), F(6085, 10000)
    assert 2-F(999, 1000)/kmax < F(417, 1000)
    assert 8**4170 < 3**4170 * 5**2598
    e = 53 * 10000
    assert 8**e < 3**e * 5**(7 * (9*6299 - 10000))
    assert F(11, 4)*(kmin-F(501, 1000)) > F(35, 100)
    assert F(11, 4)*(kmax-F(499, 1000)) < F(37, 100)
    assert 2*kmax*F(37, 100) < F(499, 1000)
    assert F(35, 100)*(1-p) > 6*(kmax-p)


def finite():
    count = 0
    for n in range(1, 15):
        cells = {}
        for letters in product("01", repeat=n):
            word = "".join(letters)
            q = word.count("1")
            num = dyadic_numerator(word, 0)
            key = q, num % (3**q)
            row = cells.setdefault(key, set())
            assert num not in row
            row.add(num)
            if word[0] == "1":
                continue
            terminal = dyadic_numerator(word, -1)
            assert terminal % 2
            for t in range(n):
                assert (3**word[n-t:].count("1")) << (n-t) <= 2*(terminal+(1 << n))
            count += 1
        for (q, _), row in cells.items():
            a = sorted(row)
            assert all(r-l >= 3**q for l, r in zip(a, a[1:]))
    print("signed words tested", count)


if __name__ == "__main__":
    constants()
    finite()

