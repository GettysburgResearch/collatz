"""Finite arithmetic checks for CycleSpread.md, using the standard library."""

from fractions import Fraction
from itertools import combinations, product
from math import comb, factorial, gcd, lcm, prod

from check_cycle_layers import check, determinant


def polynomial(roots):
    a = [Fraction(1)]
    for r in roots:
        b = [Fraction(0)] * (len(a) + 1)
        for j, x in enumerate(a):
            b[j] -= x * r
            b[j + 1] += x
        a = b
    return a


def rows(roots, length):
    """Remainders of powers modulo the specified monic polynomial."""
    p = polynomial(roots)
    v = [Fraction(1)] + [Fraction(0)] * (len(roots) - 1)
    for _ in range(length):
        yield v
        v = [a - v[-1] * b for a, b in zip([0] + v[:-1], p)]


def det_q(matrix):
    scale = lcm(*(x.denominator for row in matrix for x in row))
    return Fraction(determinant([[int(x * scale) for x in row] for row in matrix]),
                    scale ** len(matrix))


def test_alternants():
    count = 0
    for root_list in [(1, 2, 3), (Fraction(1, 2), Fraction(-2, 3), 7),
                      (1, 1, 1), (3, 3, 3, 3), (Fraction(-1, 2),) * 3]:
        roots = tuple(map(Fraction, root_list))
        n = len(roots)
        remainder = list(rows(roots, 10))
        for indices in combinations(range(10), n):
            det = det_q([remainder[i] for i in indices])
            if len(set(roots)) == n:
                vand = prod(b - a for a, b in combinations(roots, 2))
                evaluate = [[a ** j for a in roots] for j in indices]
                check(det == det_q(evaluate) / vand, ("Vandermonde", roots, indices))
            else:
                # Confluent evaluation with divided derivatives at one repeated root.
                evaluate = [[comb(j, k) * roots[0] ** (j - k)
                             for k in range(n)] for j in indices]
                check(det == det_q(evaluate), ("repeated roots", roots, indices))
            W = max(indices) + 1
            bound = factorial(n) * (W + 1) ** (n * (n - 1) // 2)
            bound *= prod(max(1, abs(a)) ** W for a in roots)
            check(abs(det) <= bound, ("archimedean", roots, indices))
            denom = lcm(*(x.denominator for x in polynomial(roots)))
            check((det * denom ** W).denominator == 1, ("denominator", roots, indices))
            count += 1
    return count


def test_lattice(matrix):
    n = len(matrix[0])
    minors = {}
    for I in combinations(range(len(matrix)), n):
        minors[I] = det_q([matrix[i] for i in I])
    pivot = max(minors, key=lambda key: abs(minors[key]))
    check(minors[pivot] != 0, ("singular", matrix))
    denominator = lcm(*(d.denominator for d in minors.values()))
    ints = [int(d * denominator) for d in minors.values()]
    primitive = max(map(abs, ints)) // gcd(*ints)
    basis = [matrix[i] for i in pivot]
    row_coordinates = []
    for row in matrix:
        vec = []
        for j in range(n):
            b = basis.copy()
            b[j] = row
            vec.append(det_q(b) / minors[pivot])
        check(max(map(abs, vec)) <= 1, ("maximum pivot", row))
        check(all(sum(c * b[j] for c, b in zip(vec, basis)) == row[j]
                  for j in range(n)), ("coordinates", row))
        row_coordinates.append(vec)
    # The lattice index is the common denominator of all normalized maximal minors.
    check(lcm(*((d / minors[pivot]).denominator for d in minors.values())) == primitive,
          ("index", pivot))
    # Enumerate the lattice cosets modulo Z^n for the smaller examples.
    if primitive < 5000:
        cosets = {(0,) * n}
        for row in row_coordinates:
            shift = tuple(int(v * primitive) % primitive for v in row)
            check(all((v * primitive).denominator == 1 for v in row), ("order", row))
            group = cosets.copy()
            while True:
                step = {tuple((x + a) % primitive for x, a in zip(v, shift))
                        for v in group}
                if step <= group:
                    break
                group |= step
            cosets = group
        check(len(cosets) == primitive, ("cosets", pivot))
    return len(minors), primitive


def test_two_shifts():
    count = 0
    for m in range(3, 6):
        # Order-two characters. One has a repeated root and the other a rational root.
        M = [[1, j, Fraction((-1) ** t) * Fraction(2, 3) ** j]
             for j in range(m) for t in range(2)]
        count += test_lattice(M)[0]
    # Conjugate characters of order four with roots (1+i)/2 and (1-i)/2.
    # Use real and imaginary parts as rational coordinates.
    for m in range(2, 5):
        re, im = Fraction(1), Fraction(0)
        M = []
        for j in range(m):
            for t in range(4):
                x, y = re, im
                for _ in range(t):
                    x, y = -y, x
                M.append([1, (-1) ** t * 2 ** j, x, y])
            re, im = (re - im) / 2, (re + im) / 2
        count += test_lattice(M)[0]
    return count


def test_levels():
    controls = selections = 0
    for q, e in [(67, 109), (127, 211), (281, 451)]:
        for g in (1, 3):
            p = q * g
            for N in (1, 2, 5):
                word = [1] * p
                for j in range(g * (e - q)):
                    word[(j % N) * (p // N)] += 1
                S = 0
                K, rows_read = [], []
                for i in range(p):
                    K.append(S - i * e // q)
                    rows_read.append(q - 1 - i * e % q)
                    S += word[i]
                K = [k - min(K) for k in K]
                L = max(K)
                check(all(K[(i + 1) % p] >= k - 1 for i, k in enumerate(K)), "unit step")
                for start in range(0, q, 9):
                    W = q // 2
                    hits = [i for i, j in enumerate(rows_read) if (j - start) % q < W]
                    Q = max(b - a for a, b in zip(hits, hits[1:] + [hits[0] + p]))
                    seen = {K[i] for i in hits}
                    check(all(any(e in seen for e in range(u, u + Q + 1))
                              for u in range(L - Q + 1)), ("coverage", q, e, start))
                    for D in (1, 2, 3):
                        if L >= 4 * D * (Q + 1):
                            a = L // (2 * D)
                            selected = [min(v for v in seen if v >= i * a)
                                        for i in range(2 * D)]
                            check(all(y - x >= a - Q for x, y in zip(selected, selected[1:])),
                                  ("separated", q, e, start, selected))
                            selections += 1
                    controls += 1
    return controls, selections


def main():
    print("alternants, maximal minors, coverage windows, separated selections")
    print(test_alternants(), test_two_shifts(), *test_levels())


if __name__ == "__main__":
    main()
