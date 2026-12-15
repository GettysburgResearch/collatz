"""Exact finite calendar checks for STOP, MAXWELL, CONTENT and INTERSECTION.

These are tests of the finite changes of variables, not statistical tests.
They establish no limiting probabilities or analytic inputs.
"""
from __future__ import annotations

from collections import Counter
from fractions import Fraction
from itertools import product
from math import comb, floor
from typing import Iterable

from check_observations import T, paths, require


def date(level: int, grade: int) -> int:
    """Floor of level + grade * log2(3) for nonnegative integer grade."""
    return level + (3 ** grade).bit_length() - 1


def width(t: int, q: int) -> Fraction:
    return Fraction(2 ** t, 3 ** q)


def forward(x: int, t: int) -> tuple[int, int]:
    q = 0
    for _ in range(t):
        q += x % 2
        x = T(x)
    return x, q


def crossing(x: int, t: int, j: int, m: int) -> tuple[int, int, int]:
    """Cross the contraction threshold S(t,j)-m using integer comparisons."""
    i = q = 0
    while width(i, q) * 2 ** m < width(t, j):
        require(i < t)
        q += x % 2
        x = T(x)
        i += 1
    return i, q, x


def test_calendar() -> None:
    count = 0
    for y, level, j in product((2, 5, 11, 19), (5, 7, 9), range(9)):
        t = date(level, j)
        R = width(t, j)
        require(2 ** (level - 1) < R <= 2 ** level)
        for word in paths(y, t, True):
            if word.q[-1] != j:
                continue
            x = word.x[-1]
            beta = word.beta[-1]
            for lift_index in (0, 3):
                y1 = y + lift_index * 3 ** j
                x1 = x + lift_index * 2 ** t
                require(forward(x1, t) == (y1, j))
                for fraction in (Fraction(0), Fraction(2, 5), Fraction(6, 7)):
                    v = beta - fraction / R
                    require(R * (y1 - v) == x1 + fraction)
                    require(floor(R * (y1 - v)) == x1)
                require(floor(R * (y1 - (beta - 1 / R))) == x1 + 1)
                for m in range(1, level):
                    i, q, z = crossing(x1, t, j, m)
                    remaining = j - q
                    require(t - i == date(m, remaining))
                    require(forward(z, t - i) == (y1, remaining))
                    require(2 ** (m-1) < width(t-i, remaining) <= 2 ** m)
                    require(z == word.x[t-i] + lift_index * 2 ** (t-i) * 3 ** q)
                    count += 1
    require(count > 500)
    print(f"Exact strip cells, integer lifts and child passages on {count} cuts")


def fair_tail(x: Fraction, level: int, length: int) -> int:
    """Count continued fair words staying strictly above the width threshold."""
    states = Counter({x: 1})
    for _ in range(length):
        next_states = Counter()
        for prior, mass in states.items():
            for scale in (Fraction(2), Fraction(2, 3)):
                new = prior * scale
                if new > 2 ** level:
                    next_states[new] += mass
        states = next_states
    return sum(states.values())


def test_last_exit() -> None:
    tests = ties = 0
    for length in range(5, 15):
        for level in range(1, length):
            weights = Counter()
            for bits in product(range(2), repeat=length):
                j = 0
                previous = (0, 0)
                for t, bit in enumerate(bits, 1):
                    j += bit
                    if width(t, j) <= 2 ** level:
                        previous = (t, j)
                if previous[0] < length:
                    weights[previous] += 1
            for (t, j), count in weights.items():
                require(t == date(level, j))
                R = width(t, j)
                ties += (R == 2 ** level)
                # The first t bits are freely chosen subject only to their total.
                require(count == comb(t, j) * fair_tail(R, level, length-t))
                tests += 1
    require(ties > 10)
    print(f"Fair last-exit identity on {tests} grade cells including {ties} ties")


def lifts(v: Fraction, R: Fraction, T0: int, D: int) -> Iterable[tuple[int, Fraction]]:
    for change in range(-2, 3):
        yield change, v - change * D * 2 ** T0 / R


def test_simultaneous() -> None:
    # r_i = 2^u 3^v B_i/D. The list includes a reflection and odd denominators.
    D, M, T0 = 7, 48, 23
    data = [(7, 0, 0, 6), (35, -2, 0, 8), (-7, 0, 0, 9),
            (1, 1, 1, 10), (-35, -3, 1, 7), (11, 6, -2, 8)]
    jstar = max(j + abs(v) for _, _, v, j in data)
    tstar = date(M, jstar)
    R = width(tstar, jstar)
    tests = early = 0
    for B, u, v, ji in data:
        slope = Fraction(B, D) * Fraction(2) ** u * Fraction(3) ** v
        yi, ci = 25 + abs(B), Fraction(B, 17)
        ti = date(M, ji)
        Ti = T0 + ti - tstar + u
        require(Ti > 0)
        for j, offset, input_index in product(range(ji-4, ji+1), range(-2, 3), range(8)):
            start_date = ti - date(M, j)
            h = Ti - start_date
            require(h > 0)
            argument = Fraction(input_index, 9)

            def source(at: Fraction) -> int:
                return floor(width(date(M, j), j) * (yi - slope * at - ci)) + offset

            x = source(argument)
            p, q = forward(x, h)
            G = ji - j + q
            e = jstar - ji + v + G
            require(e >= 0)
            # Remaining real scale from any contributing grade with this label.
            require(width(date(M, j), j) / width(h, q)
                    == width(ti, ji) / width(Ti, G))

            for change, at in lifts(argument, R, T0, D):
                x1 = source(at)
                require(x1 - x == B * 3 ** (jstar - j + v) * 2 ** h * change)
                p1, q1 = forward(x1, h)
                require(q1 == q and p1 - p == B * 3 ** e * change)
                early += (Ti > T0)
                tests += 1
    require(early > 0)
    print(f"Simultaneous signed affine lift and calendar laws on {tests} cases")


if __name__ == "__main__":
    test_calendar()
    test_last_exit()
    test_simultaneous()
