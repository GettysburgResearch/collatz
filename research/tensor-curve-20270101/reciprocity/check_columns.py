"""Small exact checks for Columns.md. No arithmetic scale bound is tested."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, permutations, product
from math import prod


def tableau_counts(m, r, degree):
    """Enumerate rectangular tableaux by their separate row-index counts."""
    sets = tuple(combinations(range(m), r))
    counts = Counter()

    def visit(left, previous, weight):
        if not left:
            counts[tuple(weight)] += 1
            return
        for next_set in sets:
            if all(i <= j for i, j in zip(previous, next_set)):
                for i in next_set:
                    weight[i] += 1
                visit(left - 1, next_set, weight)
                for i in next_set:
                    weight[i] -= 1

    visit(degree, (), [0] * m)
    return counts


def dimension(m, r, degree):
    return prod(Fraction(degree + j - i, j - i)
                for i in range(r) for j in range(r, m))


def check_weights():
    cases = tableaux = 0
    for m in range(2, 8):
        for r in range(1, m):
            for degree in range(1, 5):
                counts = tableau_counts(m, r, degree)
                total = sum(counts.values())
                assert total == dimension(m, r, degree)
                # Recover the full covariance on coordinates, including off-diagonals.
                mean = Fraction(r * degree, m)
                scalar = Fraction(r * (m - r) * degree * (degree + m),
                                  m * (m * m - 1))
                for i in range(m):
                    assert sum(b[i] * n for b, n in counts.items()) == mean * total
                    for j in range(i + 1):
                        second = sum(b[i] * b[j] * n for b, n in counts.items())
                        assert second == total * (mean**2 + scalar * (
                            int(i == j) - Fraction(1, m)))
                cases += 1
                tableaux += total
            for p in (1, 3, 1001):
                degree = 100 * m * m * p
                assert 2 * dimension(m, r, degree - p) >= dimension(m, r, degree)
    return cases, tableaux


def minor(rows, matrix):
    """Integer alternating volume of r columns restricted to the given rows."""
    r = len(rows)
    def term(order):
        swaps = sum(i > j for i, j in combinations(order, 2))
        return (-1)**swaps * prod(matrix[rows[i]][j] for j, i in enumerate(order))
    return sum(map(term, permutations(range(r))))


def shift(matrix, multiples):
    return [(row[0] + sum(a * b for a, b in zip(row[1:], multiples)),
             *row[1:]) for row in matrix]


def check_translation():
    """Taylor identity after moving a hyperplane point to its smaller subspace."""
    # W spans e_1,e_2. Other columns are e_3,e_4 and span a complement in T.
    rows = list(combinations(range(5), 3))
    base = [(2, 0, 0), (3, 0, 0), (0, 1, 0), (0, 0, 1), (0, 0, 0)]
    trials = 0
    for move in product(range(-2, 3), repeat=2):
        moved = shift(base, move)
        for seed in range(6):
            direction = [tuple((2*i + j + seed*i*j + seed) % 7 - 3
                               for j in range(3)) for i in range(5)]
            # Four parameter values determine each entire cubic Taylor expansion.
            for t in range(4):
                def perturb(matrix, vector):
                    return [tuple(x + t*y for x, y in zip(row, vec))
                            for row, vec in zip(matrix, vector)]
                left = perturb(moved, shift(direction, move))
                right = perturb(base, direction)
                for row_set in rows:
                    assert minor(row_set, left) == minor(row_set, right)
                    trials += 1
    return trials


if __name__ == "__main__":
    cases, total = check_weights()
    print(f"{cases} rectangles, {total} tableaux, dimensions and covariances exact")
    print(f"{check_translation()} translated minor evaluations exact")
