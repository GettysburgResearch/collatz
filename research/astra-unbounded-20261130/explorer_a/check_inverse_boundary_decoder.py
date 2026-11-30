"""Finite exact checks for inverse-ray boundary list decoding."""

from __future__ import annotations

import json
import random
from fractions import Fraction


def demand(test, message):
    if not test:
        raise ValueError(message)


def two_power(t):
    return Fraction(2 ** max(t, 0), 2 ** max(-t, 0))


def shortcut(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def decode(mark, grade, lower):
    value = mark / 3**grade
    # Its dyadic octave is found by bit lengths, then corrected exactly.
    exponent = lower.bit_length() + value.denominator.bit_length() - value.numerator.bit_length()
    value *= two_power(exponent)
    while value >= 2 * lower:
        exponent -= 1
        value /= 2
    while value < lower:
        exponent += 1
        value *= 2
    return exponent, value, int(value)


def trial_counts():
    rng = random.Random(20261130)
    totals = dict(rays=0, candidates=0, positive_grade=0, negative_grade=0,
                  exact_center=0, actual_high_counted_mergers=0, common_prefix_checks=0)
    root = 5
    for _ in range(280):
        vertices, gaps, clocks = [root], [], [0]
        for _ in range(48):
            x = vertices[-1]
            choices = [e for e in range(1, 9) if (2**e * x - 1) % 3 == 0
                       and ((2**e * x - 1) // 3) % 3]
            e = rng.choice(choices)
            gaps.append(e)
            clocks.append(clocks[-1] + e)
            vertices.append((2**e * x - 1) // 3)
        last = len(gaps)
        # The finite outer residual replaces the infinite mark exactly.
        mark = Fraction(3**last * vertices[last], 2**clocks[last])
        totals["rays"] += 1
        for j in (18, 24, 30, 36):
            x, t = vertices[j], clocks[j]
            lower = max(1, x // 192)
            remainder = x - two_power(t) * mark / 3**j
            demand(remainder >= 0, "negative native physical remainder")
            for g in (-1, 0, 1):
                m = j - g
                D, real_candidate, u = decode(mark, m, lower)
                shift = t - D
                demand(shift >= 0, "wrong direction of exact halving")
                z = 2**shift * u
                gp, gm = max(0, g), max(0, -g)
                d = 3**gm * z - 3**gp * x
                loss = Fraction(3**gp, 3**gm) * remainder + 2**shift * (real_candidate - u)
                demand(z == Fraction(3**gp, 3**gm) * x - loss, "rounding identity")
                demand((3**gp * x + d) // 3**gm == z, "graded lift identity")
                totals["candidates"] += 1
                totals["positive_grade" if g > 0 else "negative_grade" if g < 0 else "exact_center"] += 1
                y, v, grade_y, grade_v = x, z, 0, g
                # Check common-clock equality, above the fixed initial three vertices.
                for h in range(t - clocks[3]):
                    if y == v and grade_y == grade_v and h >= shift:
                        totals["actual_high_counted_mergers"] += 1
                        uend = u
                        for _ in range(h - shift):
                            uend = shortcut(uend)
                        demand(uend == y, "decoded physical source missed the merger")
                        odd = u
                        while not odd % 2:
                            odd //= 2
                        reverse_letters = []
                        for _ in range(j + 6):
                            if odd == root:
                                break
                            nxt = 3 * odd + 1
                            e = (nxt & -nxt).bit_length() - 1
                            reverse_letters.append(e)
                            odd = nxt >> e
                        demand(odd == root and reverse_letters[-3:][::-1] == gaps[:3],
                               "recovered root prefix disagrees")
                        totals["common_prefix_checks"] += 1
                        break
                    grade_y += y % 2
                    grade_v += v % 2
                    y, v = shortcut(y), shortcut(v)
    demand(totals["actual_high_counted_mergers"] > 200, "finite merger sample too small")
    return totals


if __name__ == "__main__":
    print(json.dumps(trial_counts(), indent=2, sort_keys=True))
