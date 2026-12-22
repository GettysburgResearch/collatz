"""Finite arithmetic checks for PRECISION.md and MOVING.md, using rationals."""

from fractions import Fraction
from random import Random


def advance(x):
    """Shortcut step for a rational with odd denominator."""
    assert x.denominator % 2 == 1
    return (3 * x + 1) / 2 if x.numerator % 2 else x / 2


def trajectory(start, length):
    states, count, offset = [Fraction(start)], [0], [0]
    for i in range(length):
        bit = states[-1].numerator % 2
        states.append(advance(states[-1]))
        count.append(count[-1] + bit)
        offset.append((1 + 2 * bit) * offset[-1] + (bit << i))
        assert states[-1] * (1 << (i + 1)) == 3 ** count[-1] * start + offset[-1]
    return states, count, offset


def valuation(x, p):
    assert x
    n, d, v = abs(x.numerator), x.denominator, 0
    while n % p == 0:
        n //= p
        v += 1
    while d % p == 0:
        d //= p
        v -= 1
    return v


def verify_groups(start, length, stats):
    states, counts, _ = trajectory(start, length)
    base = [Fraction(1 << i, 3 ** count) for i, count in enumerate(counts)]
    normalized = [r * x for r, x in zip(base, states)]
    marks = []
    for i, x in enumerate(states):
        assert x.denominator == 1
        if i:
            inc = Fraction((states[i - 1].numerator % 2) << (i - 1), 3 ** counts[i])
            assert normalized[i] == normalized[i - 1] + inc
        h = x.numerator.bit_length() - 1
        if h < 2:
            continue
        e = h // 2
        # Prefer a repeated fixed denominator in the first half of the run.
        d = 1 if i < length // 2 else 1 + (i * 5 + start) % 9
        c = (d * x.numerator + (1 << (e - 1))) % (1 << e) - (1 << (e - 1))
        if abs(c) > 1 << (h // 3):
            continue
        z = base[i] * (x - Fraction(c, d))
        assert z > 0 and valuation(z, 2) >= i + e - valuation(d, 2)
        assert valuation(z, 3) >= -counts[i] - valuation(d, 3)
        marks.append((i, z, d, c, e))
        stats["marks"] += 1

    if not marks:
        return
    # Verify telescoping over distinct groups and the raw local inequalities.
    total = Fraction(start) + (marks[0][1] - start)
    group = marks[0]
    for prior, current in zip(marks, marks[1:]):
        i, a, d, c, e = prior
        j, b, f, y, g = current
        if a == b:
            s, _, first_d, _, _ = group
            increment = counts[j] - counts[s]
            value = abs(f * states[j].numerator - y)
            assert (value * 3 ** valuation(first_d, 3)) % ((1 << g) * 3 ** increment) == 0
            stats["same"] += 1
        else:
            total += b - a
            gap = b - a
            assert valuation(gap, 2) >= min(
                i + e - valuation(d, 2), j + g - valuation(f, 2)
            )
            assert valuation(gap, 3) >= -max(
                counts[i] + valuation(d, 3), counts[j] + valuation(f, 3)
            )
            assert abs(gap) <= (
                normalized[j] - normalized[i]
                + base[i] * Fraction(abs(c), d)
                + base[j] * Fraction(abs(y), f)
            )
            group = current
            stats["distinct"] += 1
    assert total == marks[-1][1]


def verify_parity(start, stats):
    states, _, _ = trajectory(start, 24)
    for j in (4, 7, 10):
        for lag in range(1, 8):
            segment, count, offset = trajectory(states[j], lag)
            assert segment[-1] == states[j + lag]
            length = 6
            matches = all(
                (states[j + t] - states[j + lag + t]) % 2 == 0
                for t in range(length)
            )
            d = (1 << lag) - 3 ** count[-1]
            c = offset[-1]
            assert matches == ((d * states[j] - c) % (1 << (length + lag)) == 0)
            if not matches:
                continue
            rational = Fraction(c, d)
            shadow, _, _ = trajectory(rational, length)
            assert all(
                shadow[t].numerator % 2 == states[j + t].numerator % 2
                for t in range(length)
            )
            for i in (j - 3, j, j + 3):
                _, q, z = trajectory(states[min(i, j)], abs(i - j))
                if i <= j:
                    a = d * 3 ** q[-1]
                    b = (c << (j - i)) - d * z[-1]
                else:
                    a = d << (i - j)
                    b = c * 3 ** q[-1] + d * z[-1]
                assert a and (a * states[i] - b) % (1 << length) == 0
                stats["parity"] += 1


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    rng = Random(20261222)
    seeds = list(range(1, 201))
    seeds.extend((1 << j) - 1 for j in range(5, 90, 3))
    seeds.extend(rng.randrange(1, 1 << 27) for _ in range(120))
    stats = dict(marks=0, same=0, distinct=0, parity=0)
    for x in seeds:
        verify_groups(x, 48, stats)
        verify_parity(x, stats)
    assert all(v > 0 for v in stats.values())
    print(f"{len(seeds)} launches checked", stats)


if __name__ == "__main__":
    main()

