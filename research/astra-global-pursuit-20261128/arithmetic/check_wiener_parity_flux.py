"""Exact coefficient and low-source forcing checks for the weighted shortcut adjoint."""

from collections import defaultdict
from fractions import Fraction


def step(n):
    return (3 * n + 1) // 2 if n & 1 else n // 2


def transport(mass):
    out = defaultdict(Fraction)
    for n, w in mass.items():
        out[step(n)] += (Fraction(2, 3) if n & 1 else 2) * w
    return out


def reduced(table):
    return {n: v for n, v in table.items() if v}


def require(condition, details):
    if not condition:
        raise ValueError(details)


def check_path(start, length):
    mass = defaultdict(Fraction)
    n = start
    amplitude = Fraction(start + 1)
    initial_weight = 1 / amplitude
    initial_mark = n * initial_weight
    for _ in range(length):
        mass[n] += 1 / amplitude
        amplitude *= Fraction(3 if n & 1 else 1, 2)
        n = step(n)
    odd_mass = sum(w for x, w in mass.items() if x & 1)
    expected = transport(mass)
    expected[start] += initial_weight
    expected[n] -= 1 / amplitude
    require(reduced(expected) == reduced(mass), (start, length, 'coefficients'))
    require(Fraction(2, 3) * odd_mass + 2 * initial_mark == 2 * n / amplitude,
            (start, length, 'first moment'))


def check_calibrations(depth):
    signed = {}
    negative = {-1: Fraction(3, 4)}
    for k in range(depth + 1):
        signed[10 << k] = Fraction(1, 1 << k)
        signed[3 << k] = Fraction(-3, 1 << k)
        if k:
            negative[-(1 << k)] = Fraction(1, 4 << k)
    for law, boundary in [(signed, (10 << depth, 3 << depth)),
                          (negative, (-(1 << depth),))]:
        incoming = transport(law)
        for n in boundary:
            incoming[n] += law[n]
        require(reduced(incoming) == reduced(law), (depth, boundary))


def main():
    count = 0
    for start in range(1, 65):
        for length in (1, 2, 5, 17, 54):
            check_path(start, length)
            count += 1
    for depth in range(1, 25):
        check_calibrations(depth)
    print(f'{count} ordinary weighted paths and 48 truncated comparison laws checked')


if __name__ == '__main__':
    main()
