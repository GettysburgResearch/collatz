"""Finite checks for ADDITIVE.md. Standard library, exact integer arithmetic."""
from collections import Counter
from fractions import Fraction
from itertools import product


def shortcut(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def block(x, length):
    grade = intercept = 0
    for bit in range(length):
        if x % 2:
            grade += 1
            intercept = intercept * 3 + (1 << bit)
        x = shortcut(x)
    return grade, intercept, x


def parity_weights(length):
    """Numerators of eta_{1/3,length}, common denominator 3**length."""
    n = 1 << length
    digits = set()
    weights = []
    for x in range(n):
        grade, intercept, terminal = block(x, length)
        assert 3**grade * x + intercept == n * terminal
        assert (-intercept * pow(3**grade, -1, n) - x) % n == 0
        digits.add((grade, intercept % n))
        weights.append(2 ** (length - grade))
    assert len(digits) == n
    assert sum(weights) == 3**length
    return weights


def moments(length, degrees):
    weights = parity_weights(length)
    n = len(weights)
    # Convolve to get integer numerators of the d/2-fold sum distribution.
    result = {}
    sums = [1] + [0] * (n - 1)
    for half in range(1, max(degrees) // 2 + 1):
        sums = [sum(x * weights[(j - i) % n] for i, x in enumerate(sums))
                for j in range(n)]
        d = 2 * half
        if d in degrees:
            result[d] = Fraction(n * sum(x * x for x in sums), 3 ** (d * length))
    return result


def check_carries():
    for length in (1, 2, 3, 4):
        # All additive quadruples for a small signed range sharing a block grade.
        classes = {}
        n = 1 << length
        for x in range(-n, n + 1):
            grade, digit, end = block(x, length)
            classes.setdefault(grade, {})[x] = (digit, end)
        for grade, entries in classes.items():
            energies = Counter(x + y for x, y in product(entries, repeat=2))
            expected = sum(c * c for c in energies.values())
            seen = 0
            for x, y, z in product(entries, repeat=3):
                w = x + y - z
                if w not in entries:
                    continue
                seen += 1
                a, b, c, d = (entries[t] for t in [x, y, z, w])
                assert n * (a[1] + b[1] - c[1] - d[1]) == a[0] + b[0] - c[0] - d[0]
            assert seen == expected


def main():
    check_carries()
    degrees = (4, 6, 8)
    table = {length: moments(length, degrees) for length in range(1, 11)}
    for d in degrees:
        assert table[1][d] == 1 + Fraction(1, 3**d)
        for length in table:
            assert table[length][d] >= 1
            for split in range(1, length):
                assert table[length][d] <= table[split][d] * table[length - split][d]
        print(f"d={d}    M(d,10) = {table[10][d]}")


if __name__ == "__main__":
    main()

