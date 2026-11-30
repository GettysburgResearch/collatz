"""Exact finite checks of both local form products over all short alignments."""

from fractions import Fraction
from itertools import product
import json


def shortcut_scaled(numerator, denominator):
    return (3 * numerator + denominator) // 2 if numerator & 1 else numerator // 2


def valuations(value):
    value = abs(value)
    if not value:
        raise ValueError("a coordinate of a local product is zero")
    factors = []
    for prime in (2, 3):
        power = 1
        while value % prime == 0:
            value //= prime
            power *= prime
        factors.append(power)
    return factors


def check():
    counts = {"alignments": 0, "dual_products": 0, "zero_group_defects": 0,
              "nonzero_group_defects": 0}
    for phase, den in ((1, 1), (-1, 1), (-5, 1), (-19, 11)):
        for source in range(1, 9):
            for pattern in product(("both", "ordinary", "reference"), repeat=5):
                ref, y = phase, source
                start = den * y - ref
                moment = grade = 0
                events = []
                for kind in pattern:
                    tau = int(kind != "reference")
                    z = tau * (y & 1)
                    rn = shortcut_scaled(ref, den) if kind != "ordinary" else ref
                    yn = shortcut_scaled(y, 1) if tau else y
                    c = 3**z * ref + den * z - 2**tau * rn
                    assert 2**tau * (den * yn - rn) == 3**z * (den * y - ref) + c
                    if c:
                        events.append((moment, grade + z, c))
                    moment += tau
                    grade += z
                    ref, y = rn, yn

                end = den * y - ref
                a = 3**grade * start
                b = 2**moment * end
                terms = [c * 2**t * 3**(grade - u) for t, u, c in events]
                assert a + sum(terms) == b
                counts["alignments"] += 1
                counts["nonzero_group_defects" if sum(terms) else "zero_group_defects"] += 1
                if not start or not end or not terms:
                    continue
                a2, a3 = valuations(a)
                b2, b3 = valuations(b)
                internal = Fraction(1)
                bound = 1
                for term, (_, _, c) in zip(terms, events):
                    t2, t3 = valuations(term)
                    internal *= Fraction(abs(term), t2 * t3)
                    bound *= abs(c)
                forward = internal * Fraction(abs(a), a3 * b2)
                backward = internal * Fraction(abs(b), b2 * a3)
                assert forward <= Fraction(bound * abs(start), 2**moment)
                assert backward <= Fraction(bound * abs(end), 3**grade)
                counts["dual_products"] += 1
    return counts


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Use normal Python so exact assertions execute.")
    print(json.dumps(check(), indent=2, sort_keys=True))
