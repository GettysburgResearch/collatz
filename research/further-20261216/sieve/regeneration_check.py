"""Finite identities in REGEN.md and PRESSURE.md, Python 3.10+.

Uses beta = 22/35 and initial width 4 for small reproducible tests.
That width is for arithmetic identities only. No pressure bound or
asymptotic assertion is checked.
"""

from collections import Counter, defaultdict
from cmath import exp, pi
from fractions import Fraction
from itertools import product
from random import Random


def scan(word):
    grade = 0
    numerator = 0
    scores = []
    for length, bit in enumerate(word, 1):
        numerator = 2 * numerator + bit * 3**grade
        grade += bit
        scores.append(22 * length - 35 * grade)
    return scores, grade, numerator


def blocks():
    clocks = defaultdict(list)
    count = 0
    width = 4
    for n in range(width, 15):
        for word in product((0, 1), repeat=n):
            scores, q, b = scan(word)
            if min(scores) <= 0:
                continue
            # A last minimum plus strictly positive residual scores
            # specifies one and only one cut.
            cuts = [
                j for j in range(width, n + 1)
                if scores[j - 1] == min(scores[width - 1:j])
                and all(v > scores[j - 1] for v in scores[j:])
            ]
            assert len(cuts) == 1
            j = cuts[0]
            _, q0, b0 = scan(word[:j])
            tail, q1, b1 = scan(word[j:])
            assert not tail or min(tail) > 0
            assert q == q0 + q1
            assert b == 2 ** (n - j) * b0 + 3**q0 * b1
            assert 0 < scores[j - 1] <= 22 * width
            count += 1
            if n != j:
                continue
            special = n == width and q == 1 and b in (1, 2)
            clocks[n, q, special].append(b)
            source = -b * pow(3**q, -1, 2**n) % 2**n
            y = source
            for bit in word[::-1]:
                assert y % 2 == bit
                y = (3**bit * y + bit) // 2
            assert 2**n * y == 3**q * source + b
    for (n, _, _), digits in clocks.items():
        assert len(set(b % 2**n for b in digits)) == len(digits)
    assert sorted(clocks[width, 1, True]) == [1, 2]
    print(f"strict cuts {count}, block classes {len(clocks)}")
    return [(2**n, 3**q, digits) for (n, q, _), digits in clocks.items()
            if n <= 8 and len(digits) <= 12]


def character(v):
    return exp(2j * pi * float(v % 1))


def check_lifts(clocks):
    """Clocks ordered from inner to outer. Direct numerator test."""
    numerator = Counter({0: 1})
    m, q = 1, 1
    for multiplier, grade, digits in clocks:
        next_num = Counter()
        for value, weight in numerator.items():
            for b in digits:
                next_num[b * m + grade * value] += weight
        numerator = next_num
        m *= multiplier
        q *= grade
    q0 = clocks[0][1]
    seen = set()
    for v in range(q):
        a, p = 1, 1
        mask = 1
        x = Fraction(0)
        for i, (multiplier, grade, digits) in enumerate(clocks):
            p *= grade
            z = Fraction(v * a, p) % 1
            assert (grade * z) % 1 == x
            y = (multiplier * z) % 1
            assert (grade * y - multiplier * x) % 1 == 0
            if i == 0:
                assert (y == 0) == (v % q0 == 0)
            x = y
            mask *= sum(character(z * b) for b in digits) / len(digits)
            a *= multiplier
        assert x not in seen
        seen.add(x)
        direct = sum(weight * character(Fraction(v * value, q))
                     for value, weight in numerator.items()) / sum(numerator.values())
        assert abs(mask - direct) < 1e-12
    assert len(seen) == q
    return q


def centered(x):
    value = x % 1
    return value if value <= Fraction(1, 2) else value - 1


def micro():
    tested = 0
    for k in range(1, 9):
        for q in range((22 * k - 1) // 35 + 1):
            for i in range(37):
                u = centered(Fraction(i, 37))
                for j in range(3**q):
                    v = centered((2**k * u + j) / 3**q)
                    states = []
                    for s in range(k + 1):
                        r = (s * q + k - 1) // k
                        m, n = 3**r, 2 ** (k - s)
                        # m * X = 2^s u, n * X = 3^(q-r) v modulo one.
                        c = pow(m, -1, n)
                        d = (1 - c * m) // n
                        states.append(centered(c * 2**s * u + d * 3 ** (q - r) * v))
                    assert states[0] == u and states[-1] == v
                    grade = 0
                    for s in range(k):
                        next_grade = ((s + 1) * q + k - 1) // k
                        label = 3 ** (next_grade - grade) * states[s + 1] - 2 * states[s]
                        assert label.denominator == 1
                        if 3**q * v == 2**k * u:
                            assert label == 0
                        grade = next_grade
                    tested += 1
    print(f"microstep refinements {tested}")


if __name__ == "__main__":
    candidates = blocks()
    rng = Random(281)
    paths, lifts = 0, 0
    for _ in range(100):
        clocks = rng.choices(candidates, k=rng.choice((2, 3)))
        if sum(grade.bit_length() for _, grade, _ in clocks) > 10:
            continue
        lifts += check_lifts(clocks)
        paths += 1
    assert paths > 25
    print(f"variable clock strings {paths}, Fourier lifts {lifts}")
    micro()
