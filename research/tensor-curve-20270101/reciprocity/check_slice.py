"""Bounded checks for Slice.md. Run with Python 3.10+ and NumPy, no -O."""

from collections import defaultdict
from itertools import combinations
from math import comb, pi

import numpy as np


def total_gap(x, n, add):
    total = 0
    for _ in range(n):
        y = 3 * x + add
        g = (y & -y).bit_length() - 1
        x = y >> g
        total += g
    return total


def words(n, t, add):
    """Enumerate compositions and compute r from affine intercepts."""
    modulus = 2 << t
    inv = pow(3 ** n, -1, modulus)
    for cuts in combinations(range(1, t), n - 1):
        b = 0
        for s in (0,) + cuts:
            b = 3 * b + (add << s)
        yield ((2 ** t - b) * inv) % modulus


def congruences(add, cap=16):
    # Exhaust all signed low residues by direct iteration and by inverse words.
    words_seen = 0
    for n in range(1, 6):
        count = 0
        for t in range(n, cap + 1):
            q = 2 << t
            rows = list(words(n, t, add))
            assert len(rows) == len(set(rows)) == comb(t - 1, n - 1)
            assert all(r % 2 == 1 and total_gap(r, n, add) == t
                       and total_gap(r - q, n, add) == t for r in rows)
            count += len(rows) * (1 << (cap - t))
            words_seen += len(rows)
        assert count == sum(total_gap(x, n, add) <= cap
                            for x in range(1, 2 << cap, 2))
    return words_seen


def characters(add):
    # Verify (9) at fixed total t before weighting the words.
    # Equality as multisets implies the relevant shifted exponential sums.
    tests = 0
    for n in range(1, 6):
        table = defaultdict(list)
        table[0, 0] = [1]
        for j in range(1, n + 1):
            for t in range(j, 15):
                table[j, t] = list(words(j, t, add))
        for t in range(n, 15):
            low = 1 << t
            lhs = sorted(r % low for r in table[n, t])
            last_one = table[n - 1, t - 1]
            shortened = [(r + low // 2) % low for r in table[n, t - 1]]
            assert lhs == sorted(last_one + shortened)
            lhs = sorted((3 * r + add) % (2 * low) for r in table[n, t])
            rhs = sorted(r << g for g in range(1, t + 1)
                         for r in table[n - 1, t - g])
            assert lhs == rhs
            tests += 2
    return tests


def gram(add, n, d):
    """Compare the finite Gram matrix to its periodized Fourier expansion."""
    length = 2 ** d
    a = np.arange(length)
    f = np.exp(2j * pi * np.outer(a, a[1:length // 2]) / length)
    proj = (f @ f.conj().T) / length
    m = length // 3
    gram = np.zeros((length, length), dtype=complex)
    lattice = np.zeros_like(gram)
    norms = np.zeros(2)
    check_norms = np.zeros(2)
    count = 0
    for t in range(n, 4 * n + 1):
        q = 2 << t
        r = np.array(list(words(n, t, add)), dtype=np.int64)
        phase = np.exp(2j * pi * np.outer(r, a) / q)
        sums = np.cumsum(phase, axis=1)
        dirichlet = sums - phase
        gram += (pi ** 2 * 4.0 ** -t / length) * (dirichlet.T @ dirichlet.conj())
        norms += 4.0 ** -t * (abs(sums[:, [m - 1, length - 1]]) ** 2).sum(axis=0)
        # Independent lattice-side construction. Use centered residues.
        s = np.where(r < q // 2, r, r - q)
        v = np.exp(2j * pi * np.outer(a, s) / q)
        weight = (pi / q / np.sin(pi * s / q)) ** 2
        lattice += (v * weight) @ v.conj().T / length
        check_norms += 4.0 / pi ** 2 * (
            np.sin(pi * np.outer([m, length], s) / q) ** 2 @ weight)
        count += len(r)
    error = np.max(abs(proj @ (gram - lattice) @ proj))
    error = max(error, np.max(abs(norms - check_norms)))
    assert error < 1e-11
    return count, error


def main():
    assert __debug__, "enable assertions"
    for add in (1, 5):
        count = congruences(add)
        tests = characters(add)
        words_checked = 0
        err = 0.0
        for n in range(2, 5):
            size, delta = gram(add, n, 7 * n // 4)
            words_checked += size
            err = max(err, delta)
        print(f"+{add}: {count} cylinders, {tests} exact dilation identities, "
              f"{words_checked} Gram terms, max discrepancy {err:.3g}")
    assert 28 ** 4 < 2 ** 7 * 9 ** 4
    assert 56 ** 4 < 2 ** 7 * 17 ** 4
    for add, sequence in ((1, [7, 11, 17, 13, 5, 1]),
                          (1, [3, 5]), (5, [1, 1]), (5, [5, 5]),
                          (5, [3, 7, 13, 11, 19, 31, 49, 19]),
                          (5, [9, 1]), (5, [15, 25, 5]), (5, [-1, 1])):
        for x, y in zip(sequence, sequence[1:]):
            assert (3 * x + add) >> total_gap(x, 1, add) == y
    assert total_gap(19, 3, 5) == 5
    print("Short orbit and threshold checks passed.")


if __name__ == "__main__":
    main()
