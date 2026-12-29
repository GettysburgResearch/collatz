"""Exact pressure bound from Boxes.md. No numerical libraries required."""

from collections import Counter
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import factorial


def ones(n, length):
    count = 0
    for _ in range(length):
        bit = n & 1
        n = ((1 + 2 * bit) * n + bit) // 2
        count += bit
    return count


def moment(length, r, s, ratio):
    """Sum over r signed translation directions, s independent origins."""
    num, den = ratio.numerator, ratio.denominator
    m = 2**length
    values = [ones(n, length) for n in range(m)]
    width = length * 2**r
    table = [num**j * den**(width - j) for j in range(width + 1)]
    total = covered = 0
    # The inner sum is invariant under permuting directions and changing
    # signs. Sort the absolute residues on the cyclic group to save work.
    for hs in combinations_with_replacement(range(m // 2 + 1), r):
        weight = factorial(r)
        q = values
        for h, f in Counter(hs).items():
            weight //= factorial(f)
            if h and h != m // 2:
                weight <<= f
            for _ in range(f):
                q = [a + b for a, b in zip(q, q[h:] + q[:h])]
        covered += weight
        total += weight * sum(table[u] for u in q) ** s
    assert covered == m**r
    return F(total, den ** (width * s))


def log_interval(x):
    """Integer certificate for a log interval of width 1/20000."""
    x = F(x)
    den = 20000
    # Truncate mantissas outwards to avoid giant powers.
    z = x.numerator.bit_length() - x.denominator.bit_length()
    scaled = x * F(2) ** (60 - z)
    n = scaled.numerator // scaled.denominator
    lower = F((n**den).bit_length() - 1, den)
    upper = F(((n + 1) ** den).bit_length(), den)
    assert upper - lower <= F(1, den)
    return lower - 60 + z, upper - 60 + z


def main():
    # r, s, block length, rational tilt
    rows = [
        (1, 7, 12, F(13, 8)),
        (2, 5, 8, F(29, 20)),
        (3, 3, 7, F(27, 20)),
        (4, 3, 6, F(6, 5)),
        (5, 2, 6, F(23, 20)),
    ]
    costs = [F(95, 100)]
    gamma_upper = F(1584963, 10**6)
    assert 3 ** 1000000 < 2 ** 1584963
    ratio = F(12, 7)
    assert log_interval(1 + ratio)[1] - log_interval(ratio)[0] / gamma_upper < costs[0]
    for r, s, length, tilt in rows:
        val = moment(length, r, s, tilt)
        cost = (log_interval(val)[1] / length
                - 2**r * s * log_interval(tilt)[0] / gamma_upper)
        print(r, s, length, cost, float(cost), flush=True)
        costs.append(cost)

    coeffs = [F(1)]
    for _, s, _, _ in reversed(rows):
        a = coeffs[0]
        tau = a / s + sum(coeffs[1:])
        coeffs = [(1 - tau) / 2, a / (2 * s)] + [b / 2 for b in coeffs[1:]]
    total = sum(w * c for w, c in zip(coeffs, costs))
    print(coeffs, total, float(total))
    assert total < F(90789, 100000)


if __name__ == "__main__":
    main()
