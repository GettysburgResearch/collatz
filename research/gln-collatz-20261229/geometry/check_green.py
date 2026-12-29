"""Integer checks for Green.md. No external data or packages."""
from fractions import Fraction as F


def shortcut(x):
    return (x if x % 2 == 0 else 3*x + 1) // 2


def check_small(bound=10000):
    # Direct convergence check for every start, with no precomputed table.
    longest = 0
    for x in range(1, bound):
        y = x
        steps = 0
        while y != 1:
            y = shortcut(y)
            steps += 1
            assert steps < 1000
        longest = max(longest, steps)
    print("starts below", bound, "all reach 1; longest shortcut count", longest)
    for k in range(1, 128):
        smallest_larger_power = 1 << (3**k).bit_length()
        assert smallest_larger_power * bound**k > (3*bound + 1)**k
    assert (3*bound + 1)**5 < 2**8 * bound**5
    print("cycle lengths 1..127 excluded above bound")


def check_constants():
    sig = F(101, 100)
    assert 2**101 <= (2 * sig)**100
    assert 1 - F(51, 100) * F(8, 5) >= F(18, 100)
    assert F(18, 100)**2 / 2 > F(1, 64)
    assert 2 * F(29, 100)**2 > F(1, 16)
    threshold = 10000
    assert sig / 3 * (F(1, threshold) + F(1, 2)) < F(18, 100)
    assert F(1) - sig / 3 > F(112, 100)*F(18, 100) + F(42, 100)
    print("lower constant 1/100 verified")


if __name__ == '__main__':
    check_small()
    check_constants()
