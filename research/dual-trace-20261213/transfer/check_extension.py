"""Exact checks for EXTENSION.md. Uses only the Python standard library."""

from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import combinations, product
from math import ceil, comb, gcd, isqrt


def check(condition, *data):
    if not condition:
        raise AssertionError(data)


def divisors(n):
    for i in range(1, isqrt(n) + 1):
        if n % i == 0:
            yield i
            if i * i != n:
                yield n // i


@lru_cache(None)
def mobius(n):
    return 1 if n == 1 else -sum(mobius(i) for i in divisors(n) if i < n)


@lru_cache(None)
def ramanujan(m, g):
    return sum(d * mobius(m // d) for d in divisors(g))


def full_degree_sum(a, b, s, opposite, offsets):
    modulus = b**s + a**s if opposite else abs(b**s - a**s)
    degree = 2 * s if opposite else s
    total = 0
    for m in divisors(modulus):
        # The order of the multiplier on roots of exact order m.
        e = min(k for k in divisors(degree) if (a**k - b**k) % m == 0)
        if e == degree:
            total += sum(ramanujan(m, gcd(c, m)) for c in offsets)
    return Fraction(total, modulus)


def tensor_trace(a, b, digits, k, d, opposite):
    """Trace of a finite independent transition table, with J if requested."""
    counts = Counter({0: 1})
    for j in range(k):
        next_counts = Counter()
        sign = -1 if opposite and j % 2 else 1
        for v, t in counts.items():
            for c in digits:
                next_counts[v + sign * c] += t
        counts = next_counts
    radius = k * max(digits) // abs(b - a)
    edges = {}
    for x in range(-radius, radius + 1):
        row = {}
        for c, t in counts.items():
            y, r = divmod(a * x + c, b)
            if not r and abs(y) <= radius:
                row[y] = t
        check(sum(row.values()) <= len(digits) ** (k - 1), "row", k, x)
        edges[x] = row
    result = 0
    for x in edges:
        line = Counter({x: 1})
        for _ in range(d):
            next_line = Counter()
            for y, t in line.items():
                for z, m in edges[y].items():
                    next_line[z] += t * m
            line = next_line
        result += line[-x if opposite else x]
    return result


def ordinary_count(n, q, radius, s):
    count = 0
    for x in range(-radius, radius + 1):
        y, good = x, True
        for _ in range(s):
            ones = 0
            for _ in range(n):
                e = y % 2
                y = (3**e * y + e) // 2
                ones += e
            if ones != q:
                good = False
                break
        count += int(good and y == x)
    return count


def check_case(n, q, s):
    a, b = 3**q, 2**n
    digits = [
        sum(2**i * 3 ** (q - 1 - j) for j, i in enumerate(w))
        for w in combinations(range(n), q)
    ]
    K, M = len(digits), max(a, b)
    check(len({c % b for c in digits}) == K == comb(n, q), "digits")
    check(max(digits) == 2 ** (n - q) * (a - 2**q), "maximum")
    R = Fraction(max(digits), abs(b - a))
    theta = Fraction(K, M)
    offsets = [
        sum(a ** (s - 1 - j) * b**j * c for j, c in enumerate(w))
        for w in product(digits, repeat=s)
    ]
    check(len({c % b**s for c in offsets}) == K**s, "block injectivity")
    C = ordinary_count(n, q, int(R), s)
    check(C == sum(c % abs(b**s - a**s) == 0 for c in offsets), "period")
    for i, j in ((1, 0), (0, 1), (1, 1), (1, 3), (3, 1), (2, 3)):
        check(all(c % (i * b**s + j * a**s) for c in offsets), "opposite", i, j)

    cases = 0
    for opp in (False, True):
        def modulus(d):
            return b**d + a**d if opp else abs(b**d - a**d)

        terms = {}
        for k in divisors(s):
            if not opp or k % 2:
                d = s // k
                trace = tensor_trace(a, b, digits, k, d, opp)
                cases += 1
                if k == 1:
                    check(trace == (0 if opp else C), "tensor base", n, q, s)
                terms[k] = Fraction(modulus(d) * trace, modulus(s))
        value = sum(mobius(k) * term for k, term in terms.items())
        if opp and (s & (s - 1)) == 0:
            value -= Fraction(K**s, modulus(s))
        character_value = full_degree_sum(a, b, s, opp, offsets)
        check(value == character_value, "inversion", n, q, s, opp, value, character_value)
        if opp:
            bound = 2 * ceil(R) * theta ** ((2*s + 2)//3) / (1 - theta) + theta**s
            check(abs(value) <= bound, "opposite bound")
        else:
            bound = ceil(R) * theta ** ((s + 1)//2) / (1 - theta)
            check(abs(value - C) <= bound, "ordinary bound")
            second = ceil(R) * theta ** ((2*s + 2)//3) / (1 - theta)
            check(abs(value - C + terms.get(2, 0)) <= second, "second bound")
    return len(offsets), C, cases


def main():
    # Both orientations, including the standard positive and three negative laps.
    parameters = (
        (1, 1, 9), (2, 1, 12), (3, 1, 8), (3, 2, 8),
        (4, 2, 6), (4, 3, 5), (5, 3, 4), (5, 4, 4),
        (6, 3, 3), (6, 4, 3), (8, 5, 2), (11, 7, 2),
    )
    total = roots = traces = cases = 0
    for n, q, last in parameters:
        for s in range(1, last + 1):
            words, C, t = check_case(n, q, s)
            total += words
            roots += C
            traces += t
            cases += 1
    print(f"PASS {cases} extensions, {total} blocked words, {traces} tensor traces, "
          f"{roots} signed fixed points counted with repetitions")


if __name__ == "__main__":
    main()
