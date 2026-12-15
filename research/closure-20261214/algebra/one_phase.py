"""Exact finite checks of single rational phases and period estimates."""

from collections import defaultdict
from fractions import Fraction
from functools import cache


def plus(x, y):
    return x[0] + y[0], x[1] + y[1]


def times(x, y):
    return x[0] * y[0] - x[1] * y[1], x[1] * y[0] + x[0] * y[1]


def square(z):
    return z[0] ** 2 + z[1] ** 2


def phase(n):
    return Fraction(n * n - 1, n * n + 1), Fraction(2 * n, n * n + 1)


def powers(z, length):
    values = [(1, 0)]
    for _ in range(length):
        values.append(times(values[-1], z))
    return values


def verify_iteration(n, t):
    z = phase(n)
    assert square(z) == 1
    y_max = 3**t // 2**t
    weights = powers(z, t)

    @cache
    def row(j, y):
        if j == 0:
            return Fraction(1, y), 0
        value = row(j - 1, 2 * y)
        if y % 3 == 2:
            branch = row(j - 1, (2 * y - 1) // 3)
            value = plus(value, times(z, branch))
        return value

    truth = defaultdict(lambda: (0, 0))
    for x in range(1, (y_max << t) + 1):
        y, k = x, 0
        for _ in range(t):
            k += y & 1
            y = (3 * y + 1) // 2 if y & 1 else y // 2
        if 3 <= y <= y_max:
            term = times((Fraction(1, x), 0), weights[k])
            truth[y] = plus(truth[y], term)
    for y in range(3, y_max + 1):
        assert row(t, y) == truth[y]
    return max(0, y_max - 2)


def verify_packets(n):
    z = phase(n)
    m = times(plus((1, 0), z), (Fraction(1, 2), 0))
    assert 1 - square(m) == Fraction(1, n * n + 1)
    length = 18
    neg_z = powers((z[0], -z[1]), length)
    m_power = powers(m, 7 * length)
    cases = 0
    for period in range(3, length + 1):
        for q in range(period // 2 + 1, period):
            if 35 * q <= 22 * period:
                continue
            step = times(m_power[period], neg_z[q])
            den = square(plus((1, 0), times((-1, 0), step)))
            kernel = (1 - square(m_power[period])) / den
            contribution = 0
            for b in range(period):
                partial = (0, 0)
                for lapse in range(6):
                    value = times(m_power[b + lapse * period],
                                  powers(neg_z[q], lapse)[-1])
                    partial = plus(partial, value)
                contribution += square(partial) / (1 + n * n)
            assert contribution <= 4 * kernel
            cases += 1
    return cases


if __name__ == "__main__":
    print("row values", sum(verify_iteration(n, t) for n in (1, 2, 4, 9)
                            for t in range(3, 10)))
    print("packet cases", sum(verify_packets(n) for n in (1, 2, 4, 9, 20)))

