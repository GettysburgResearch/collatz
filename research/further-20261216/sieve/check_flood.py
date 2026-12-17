"""Small exact tests for Shadow and Flood. No asymptotic estimates are tested."""

from collections import Counter
from fractions import Fraction
from itertools import product

M = 4


def lifts(x, grade):
    """All centered outputs with their integer labels. x has odd denominator."""
    q = 3 ** grade
    for raw in range(q):
        y = (M * x + raw) / q
        y -= (y + Fraction(1, 2)) // 1
        a = q * y - M * x
        assert -Fraction(1, 2) < y < Fraction(1, 2)
        assert a.denominator == 1
        yield int(a), y


def paths(x, grades):
    if not grades:
        yield ()
        return
    for a, y in lifts(x, grades[0]):
        for rest in paths(y, grades[1:]):
            yield (a,) + rest


def check_prediction():
    checks = overlaps = 0
    for left, right in [(1, 3), (2, 4), (3, 3)]:
        for x in [Fraction(-1, 3), Fraction(1, 9), Fraction(4, 9)]:
            answers = {}
            for grades in product(range(3), repeat=left + right):
                if 3 ** sum(grades) >= M ** right:
                    continue
                for labels in paths(x, grades):
                    hints = tuple(
                        (j, labels[j], sum(grades[:j]))
                        for j in range(left, len(labels))
                        if labels[j]
                    )
                    for i in range(left):
                        key = (grades[:i + 1], labels[:i], hints)
                        checks += 1
                        if key in answers:
                            overlaps += 1
                            assert answers[key] == labels[i]
                        answers[key] = labels[i]
    assert overlaps
    print(f"Causal predictions  {checks:,} comparisons, {overlaps:,} shared keys")


def check_neighbors():
    """Check the stronger count version used before taking Shannon entropy."""
    checks = 0
    for support in range(1, 1 << 9):
        weights = [(1 + (j % 3)) * ((support >> j) & 1) for j in range(9)]
        for r in (1, 2, 4):
            for shift in range(8 * r):
                cells = Counter()
                for j, w in enumerate(weights):
                    cells[(j + shift) // r] += w
                for R in (1, 3, 6):
                    lhs = sum(
                        min(w, sum(cells.get(i + d, 0) for d in range(1, R + 1)))
                        for i, w in cells.items()
                    )
                    edge = sum(w for i, w in cells.items() if i % 8 >= 8 - R)
                    excess = 0
                    for parent in {i // 8 for i in cells}:
                        group = [cells.get(8 * parent + d, 0) for d in range(8)]
                        excess += sum(group) - max(group)
                    assert lhs <= edge + 2 * excess
                    checks += 1
    print(f"Neighbor minima     {checks:,} exact weighted inequalities")


# Integer coefficient vectors of zeta^(j) for zeta of order 3^r, canonical
# modulo Phi_{3^r}. All Fourier sums below have integer coefficients after
# clearing the elementary denominators.
def canonical(terms, order):
    third = order // 3
    assert third >= 1
    result = Counter()
    for j, w in terms.items():
        if j >= 2 * third:
            result[j - 2 * third] -= w
            result[j - third] -= w
        else:
            result[j] += w
    return {j: w for j, w in result.items() if w}


digits = {
    0: (0,),           # 00
    1: (1, 2),         # 10 and 01, read in chronological order
    2: (5,),           # 11
}


def prepended(nu, grade):
    """Conditional inverse operator with its digit-count denominator cleared."""
    q = 3 ** grade
    out = Counter()
    for y, w in nu.items():
        for digit in digits[grade]:
            x, rem = divmod(M * y - digit, q)
            if rem == 0:
                out[x] += w * q
    return out


def check_fourier():
    checks = active = initial = 0
    terminals = [
        Counter({-2: 1}),
        Counter({1: 2, 7: 3, -11: 5}),
        Counter({y: y * y + 1 for y in range(-9, 12)}),
    ]
    for nu_end in terminals:
        for n in range(1, 5):
            for grades in product(range(3), repeat=n):
                levels = [nu_end]
                for grade in reversed(grades):
                    levels.append(prepended(levels[-1], grade))
                levels.reverse()
                # Extra first-bit Fourier expansion. Clear the factor 1/3.
                begin = sum(
                    w * (3 * int(y % 3 == 2) - 1) for y, w in levels[0].items()
                )
                terms = Counter()
                for y, w in levels[0].items():
                    for sign in (-1, 1):
                        terms[sign * (2 * y - 1) % 3] += w
                assert canonical(terms, 3) == ({0: begin} if begin else {})
                initial += 1

                order = 3
                for s, k in enumerate(grades):
                    q = 3 ** k
                    next_order = order * q
                    # The lift expansion is checked for every primitive phase.
                    for v in range(order):
                        if v % 3 == 0:
                            continue
                        left, right = Counter(), Counter()
                        for x, w in levels[s].items():
                            left[q * M * v * x % next_order] += w
                        for offset in range(q):
                            u = M * v + offset * order
                            for digit in digits[k]:
                                for y, w in levels[s + 1].items():
                                    right[u * (M * y - digit) % next_order] += w
                        assert canonical(left, next_order) == canonical(right, next_order)
                        checks += 1
                        active += int(bool(canonical(left, next_order)))
                    order = next_order
    assert active
    print(f"Fourier expansions  {checks:,} lifts, {active:,} nonzero, {initial:,} initial")


if __name__ == "__main__":
    check_prediction()
    check_neighbors()
    check_fourier()
