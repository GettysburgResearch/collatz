"""Bounded exact checks for Rank.md. No distributional claim is tested."""
from fractions import Fraction
from itertools import product
from math import prod


def checks_for_gaps(gaps, bound, order):
    """Realize specified gaps by an actual positive start above (1)."""
    total = sum(gaps)
    offsets = [Fraction(0)]
    clock = 0
    for i, gap in enumerate(gaps):
        offsets.append(offsets[-1] + Fraction(2**clock, 3**(i + 1)))
        clock += gap
    h = len(gaps)
    modulus = 2**(total + 1)
    residue = (2**total - int(3**h * offsets[-1])) * pow(3**h, -1, modulus)
    x = 2**256 + residue % modulus
    assert bound < 3**(order * (order + 1) // 2)
    assert x > (4 * order * h * bound * 3**(order * total)
                * 2**((order + 1) * total))
    y = x
    corrections = []
    for i, gap in enumerate(gaps):
        numerator = 3*y + 1
        assert numerator & -numerator == 1 << gap
        corrections.append(Fraction(numerator, 3*y))
        assert corrections[-1] == (x + offsets[i+1]) / (x + offsets[i])
        y = numerator >> gap
    exponents = [range(-bound, bound + 1)] * h
    checked = 0
    for powers in product(*exponents):
        if not any(powers):
            continue
        diff = [a - b for a, b in zip((0,) + powers, powers + (0,))]
        assert sum(diff) == 0
        assert any(sum(u * c**k for u, c in zip(diff, offsets))
                   for k in range(1, order + 1))
        ratio = prod(r**e for r, e in zip(corrections, powers))
        assert ratio != 1
        assert max(ratio.numerator, ratio.denominator) * 4*h*bound*2**total >= x
        checked += 1
    return checked


def vanishing(order):
    """Constant gap one gives equality in the endpoint divisibility test."""
    polynomial = [1]
    for j in range(order + 1):
        out = [0] * (len(polynomial) + 1)
        for i, u in enumerate(polynomial):
            out[i] -= 2**j * u
            out[i + 1] += 3**j * u
        polynomial = out
    assert polynomial[-1] == 3**(order * (order + 1) // 2)
    offsets = [1 - Fraction(2, 3)**i for i in range(len(polynomial))]
    for k in range(order + 2):
        moment = sum(u * c**k for u, c in zip(polynomial, offsets))
        assert (moment == 0) == (k <= order)


if __name__ == "__main__":
    count = sum(checks_for_gaps(gaps, 2, 1)
                for gaps in product((1, 2, 3), repeat=3))
    count += sum(checks_for_gaps(gaps, 4, 2)
                 for gaps in product((1, 2), repeat=3))
    for k in range(1, 13):
        vanishing(k)
    print(f"{count} signed products, 12 sharp endpoint divisibility examples")
