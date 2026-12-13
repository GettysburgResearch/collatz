"""Finite tests of the identities behind WEAK. No tail estimates."""

from fractions import Fraction
from itertools import product

from check_gram import inner, pull, push, require, sub


def lift_square(f):
    n = 3 * len(f)
    result = [Fraction(0)] * n
    for x, value in enumerate(f):
        y = 3 * x + 1
        period = 2 * len(f)
        for g in range(1, period + 1):
            y = (y + n * (y & 1)) // 2
            result[y] += Fraction(9 * 4**(period - g), 4**period - 1) * value
    require(sum(result) == 3 * sum(f))
    return result


def square(f):
    return [v * v for v in f]


def q_op(f):
    return sub(pull(push(f)), f)


def mixed():
    count = 0
    for depth in range(1, 4):
        size = 3**depth
        u = [Fraction(2 * x + 3, size) for x in range(size)]
        v = [Fraction(3 * x + 1, 2 * size) for x in range(size)]
        cross = sub([x * y for x, y in zip(push(u), push(v))],
                    lift_square([x * y for x, y in zip(u, v)]))
        require(sum(cross) / len(cross) == inner(u, q_op(v)))
        require(inner(u, q_op(v)) == inner(q_op(u), v))
        require(min(cross) >= 0 and min(q_op(u)) >= 0)
        count += len(cross)
    return count


def tilted():
    checks = 0
    # The identity (8) tested on finite lists with both laws truncated.
    for n in range(1, 4):
        m = 3**n
        source = [Fraction(1 + ((y * y + 2 * y) % 19), 5) for y in range(m)]
        fair = [Fraction(0)] * m
        total = 0
        for gaps in product(range(1, 6), repeat=n):
            z = 0
            for g in gaps:
                z = (3 * z + 1) * pow(2, -g, m) % m
            weight = Fraction(1, 2**sum(gaps))
            slope = m * weight
            fair[z] += slope
            total += m * weight**2 * source[z] / slope
            checks += 1
        require(inner(fair, source) == total)
    return checks


def tails():
    f = [Fraction(-1), Fraction(0), Fraction(1)]
    rows = [f]
    for _ in range(3):
        rows.append(push(rows[-1]))
    size = len(rows[-1])
    # Z_{n+1} <= K Z_n and the corresponding square identity
    # on finite sums, using a common finest depth for each.
    count = 0
    for n in range(3):
        before = [sum(abs(row[x % len(row)]) for row in rows[n:-1])
                  for x in range(size // 3)]
        after = [sum(abs(row[x % len(row)]) for row in rows[n + 1:])
                 for x in range(size)]
        major = square(push(before))
        require(all(a <= b for a, b in zip(square(after), major)))
        cross = sub(major, lift_square(square(before)))
        require(min(cross) >= 0 and sum(cross) / size == inner(before, q_op(before)))
        count += size
    return count


if __name__ == "__main__":
    print(f"trit weak endpoint: {mixed()} cross terms, {tilted()} tilted words,"
          f" {tails()} square majorants")
