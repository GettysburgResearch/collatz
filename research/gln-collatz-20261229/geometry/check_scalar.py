"""Integer and rational checks for Scalar.md. Python 3."""
from fractions import Fraction as F
from check_green import check_small


def check_scalar():
    check_small()
    M = 10000
    for k in range(1, 192):
        smallest_larger_power = 1 << (3**k).bit_length()
        assert smallest_larger_power * M**k > (3*M + 1)**k
    assert (3*M + 1)**100 < 2**159 * M**100
    assert 6**3 < 4**4
    r = F(19, 20)
    b = F(1997, 2000)
    assert (3/(4-r**2))**100 < b**100 * r**59
    assert 1/(1-b**192) < 4
    assert F(101, 300) * (F(1, M) + F(1, 2)) < F(18, 100)
    assert F(1, 4) - F(18, 100) == F(7, 100)
    print("scalar return and discrepancy constants pass")


if __name__ == '__main__':
    check_scalar()
