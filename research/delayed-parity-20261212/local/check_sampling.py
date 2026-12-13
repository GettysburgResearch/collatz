"""Exact shell and uniform transport, plus the finite constants of RECORDS."""

from collections import Counter
from fractions import Fraction
from math import ceil, comb

from check_terminals import stationary, step


def check(test):
    if not test:
        raise AssertionError("sampling control failed")


def push(x, n):
    for _ in range(n):
        x = step(x)
    return x


def g(t, shell):
    if shell:
        return int(1 < 3 * t <= 3)
    return t if t <= 1 else 0


def observe(x, n, suffix):
    y = push(x, n - suffix)
    mark = 0
    for _ in range(suffix):
        mark = 2 * mark + (y & 1)
        y = step(y)
    return y, mark


def direct(bound, n, shell, suffix):
    return add_weighted(Counter(), bound, n, shell, 1, suffix)


def add_weighted(out, bound, n, shell, weight, suffix):
    for x in range(1, int(bound) + 1):
        out[observe(x, n, suffix)] += Fraction(weight, x) * g(x / bound, shell)
    return out


def binomial_average(bound, n):
    for q in range(n + 1):
        yield (bound * Fraction(3 ** q, 1 << n), Fraction(comb(n, q), 1 << n))


def run(bound, n, shell, suffix):
    actual = direct(bound, n, shell, suffix)
    edges = 0
    checks = 0
    forcing = Counter()
    for j in reversed(range(suffix, n)):
        for scale, prob in binomial_average(bound, n - j - 1):
            scale *= Fraction(3, 2)
            for x in range(1, ceil(scale) + 1):
                y = observe(x, j, suffix)
                old = g(x / scale, shell)
                shifted = g((x - Fraction(1, 2)) / scale, shell)
                forcing[y] -= prob * old / (2 * x)
                if x % 3 == 2:
                    forcing[y] += prob * 3 * shifted / (2 * x - 1)
                    if bool(old) != bool(shifted):
                        edges += 1
        expected = forcing.copy()
        for scale, prob in binomial_average(bound, n - j):
            add_weighted(expected, scale, j, shell, prob, suffix)
        check(all(actual[y] == expected[y] for y in actual.keys() | expected.keys()))
        checks += 1
    return checks, edges


def records(m):
    # Prepend bits, enforcing the strict density condition at each extension.
    power = 3 ** m
    inv = pow(2, -1, power)
    addresses = set()

    def extend(weight, length, slope, offset):
        for bit in (0, 1):
            q = weight + bit
            if 8 * q <= 5 * (length + 1):
                continue
            shift = (offset + slope * bit * inv) % power
            if q == m:
                addresses.add(shift)
            else:
                extend(q, length + 1, (slope * 3 ** bit * inv) % power, shift)

    extend(0, 0, 1, 0)
    return addresses


def record_controls():
    check(97 ** 5 < 2 ** 8 * 32 ** 5)
    check((8 ** 8) ** 100 < (5 ** 5 * 3 ** 3) ** 100 * 3 ** 482)
    for x in range(1, 32):
        check(any(push(x, t) == 1 for t in range(71)))
    check([63 * p for p in stationary(9)] == [0, 8, 16, 0, 11, 4, 0, 2, 22])
    tests = {m: records(m) for m in range(2, 10)}
    for m, allowed in tests.items():
        check(allowed and all(y % 9 == 8 for y in allowed))
        if m > 2:
            check(all(y % (3 ** (m - 1)) in tests[m - 1] for y in allowed))
    hits = 0
    for x in range(1, 513):
        y = x
        peak = q = 0
        for j in range(1, 65):
            q += y & 1
            y = step(y)
            if 8 * q - 5 * j > peak:
                peak = 8 * q - 5 * j
                for m, allowed in tests.items():
                    if q >= m:
                        check(y % (3 ** m) in allowed)
                        hits += 1
    return hits


if __name__ == "__main__":
    results = [run(Fraction(a, b), n, shell, length)
               for a, b in ((1, 4), (1, 1), (5, 3), (11, 1), (73, 4))
               for n in range(1, 8) for shell in (False, True) for length in range(min(n, 4))]
    check(sum(e for _, e in results) > 0)
    print("Uniform and shell vector identities", sum(k for k, _ in results))
    print("Cutoff edges", sum(e for _, e in results))
    print("Record projections", record_controls())
