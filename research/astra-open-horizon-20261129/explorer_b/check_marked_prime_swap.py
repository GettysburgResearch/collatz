"""Exact finite checks of prime insertion, occupation, and the divisor gate."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd, lcm
import json


def vector(first, second):
    return (first, second)


def plus(x, y):
    return (x[0] + y[0], x[1] + y[1])


def times(x, y):
    return (x[0] * y[0] - x[1] * y[1], x[0] * y[1] + x[1] * y[0])


def conjugate(x):
    return (x[0], -x[1])


def norm(x):
    return x[0] ** 2 + x[1] ** 2


def insertion_case(k, d, seed):
    marks = range(d)
    cores = range(2)

    def first(s, xs):
        # Both expressions depend only on the multiset of marks.
        a = sum(x + 1 for x in xs)
        b = sum((x + 1) ** 2 for x in xs)
        return vector((a * seed + b + s) % 7 - 3, (b * seed - a * s) % 5 - 2)

    def second(t, x):
        return vector((t + seed * x) % 7 - 3, (seed + t * (x + 1)) % 5 - 2)

    def gram(rows):
        matrix = [[(0, 0) for _ in marks] for _ in marks]
        for row in rows:
            for i, j in product(marks, repeat=2):
                matrix[i][j] = plus(matrix[i][j], times(row[i], conjugate(row[j])))
        return matrix

    rho_a = gram(
        [first(s, (x,) + rest) for x in marks]
        for s in cores for rest in product(marks, repeat=k - 1)
    )
    rho_b = gram([second(t, x) for x in marks] for t in cores)
    trace_a = sum(rho_a[x][x][0] for x in marks)
    trace_b = sum(rho_b[x][x][0] for x in marks)
    cross_trace = (0, 0)
    for i, j in product(marks, repeat=2):
        cross_trace = plus(cross_trace, times(rho_a[i][j], rho_b[j][i]))
    assert cross_trace[1] == 0 and cross_trace[0] >= 0

    left = 0
    checked_states = 0
    checked_occupation = 0
    for s, t in product(cores, repeat=2):
        for xs in product(marks, repeat=k + 1):
            inserted = (0, 0)
            for j in range(k + 1):
                first_marks = xs[:j] + xs[j + 1:]
                inserted = plus(inserted, times(first(s, first_marks), second(t, xs[j])))
            left += norm(inserted)
            checked_states += 1
            m = sum(x % 2 == 0 for x in xs[1:])
            if m:
                weight = Fraction(k, m)
                assert sum(weight for x in xs[1:] if x % 2 == 0) == k
                checked_occupation += 1

    right = (k + 1) * (trace_a * trace_b + k * cross_trace[0])
    assert left == right
    return checked_states, checked_occupation


def check_divisors():
    gates = 0
    shifts = 0
    for a, b in ((6, 19), (9, 9), (12, 21), (31, 38), (35, 89)):
        m = min(a, b)
        lower, upper = a * b, 4 * a * b
        ds = tuple(range(m + 1, 2 * m + 1))
        coeff = Counter(s * t for s in range(a + 1, 2 * a + 1)
                        for t in range(b + 1, 2 * b + 1))
        divs = {n: tuple(d for d in ds if n % d == 0) for n in range(lower, upper + 1)}
        assert all(c <= len(divs[n]) for n, c in coeff.items())
        for h in range(41):
            actual = sum(len(divs[n]) * len(divs[n + h])
                         for n in range(lower, upper - h + 1))
            crt = 0
            for e, f in product(ds, repeat=2):
                g = gcd(e, f)
                if h % g:
                    continue
                period = lcm(e, f)
                modulus = f // g
                left = 0 if modulus == 1 else (
                    e * ((-h // g) * pow(e // g, -1, modulus) % modulus)
                ) % period
                crt += (upper - h - left) // period - (lower - 1 - left) // period
                gates += 1
            assert actual == crt
            shifts += 1
    return shifts, gates


def main():
    cases = states = occup = 0
    for k, d, seed in product(range(1, 5), range(2, 5), (1, 3, 6)):
        n, m = insertion_case(k, d, seed)
        cases += 1
        states += n
        occup += m
    shifts, gates = check_divisors()
    print(json.dumps({
        "scope": "finite exact Gaussian integer insertion and restricted-divisor counts",
        "symmetric_tensor_cases": cases,
        "core_and_mark_states": states,
        "nonzero_occupation_cases": occup,
        "shifted_divisor_correlations": shifts,
        "compatible_divisor_pairs": gates,
    }, indent=2))


if __name__ == "__main__":
    main()
