"""Exact finite checks for square-parity chirps over 2-power residue rings."""

from collections import Counter
from math import isqrt


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def shortcut(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def parity_row(j):
    states = list(range(2 ** (j + 1)))
    for _ in range(j):
        states = [shortcut(v) for v in states]
    return [1 - 2 * (v % 2) for v in states]


def check_date(j, row):
    size = len(row)
    half = size // 2
    quarter = size // 4
    require(all(row[x] == -row[x + half] for x in range(half)), "physical antiperiod")
    square = [row[x * x % size] if x % 2 else 0 for x in range(size)]
    require(all(square[(x + quarter) % size] == -square[x] for x in range(size)),
            "odd square antiperiod")
    require(all(square[-x] == square[x] for x in range(size)), "square reflection")
    require(sum(square) == 0, "square periodic mean")

    odd = range(1, size, 2)
    for h in odd:
        inverse = pow(h, -1, size)
        even_squares = Counter(h * x * x % size for x in range(0, size, 2))
        odd_squares = Counter(h * x * x % size for x in odd)
        require(all(odd_squares[r] == odd_squares[r + half] for r in range(half)),
                "odd part of the complete Gauss sum")
        for ell in odd:
            phases = Counter((h * x * x - 2 * ell * x + ell * ell * inverse) % size
                             for x in odd)
            require(phases == even_squares, "completed square coefficient")

    roots = {}
    for x in odd:
        roots.setdefault(x * x % size, set()).add(x)
    max_root = min(size // 8, isqrt((size - 1) // 2))
    for k in range(1, max_root + 1, 2):
        primary = {k, size - k, half - k, half + k}
        partner = {(x + quarter) % size for x in primary}
        require(roots[k * k] == primary, "primary harmonic aliases")
        require(roots[k * k + half] == partner, "opposite harmonic aliases")
    return max_root


def main():
    max_date = 7
    rows = [parity_row(j) for j in range(max_date + 1)]
    for sigma in (-1, 1):
        edited = [row.copy() for row in rows]
        for j in range(3, max_date + 1):
            size = len(rows[j])
            max_root = check_date(j, rows[j]) if sigma == -1 else min(
                size // 8, isqrt((size - 1) // 2))
            for k in range(1, max_root + 1, 2):
                edited[j][k * k] = sigma
                edited[j][k * k + size // 2] = -sigma
        for depth in range(1, max_date + 2):
            words = {tuple(edited[j][x % (2 ** (j + 1))] for j in range(depth))
                     for x in range(2 ** depth)}
            require(len(words) == 2 ** depth, "triangular Haar coding")
    print("Checked dates 3 through 7 for all odd chirps, all short aliases, "
          "and both edited parity codes through depth 8.")


if __name__ == "__main__":
    main()
