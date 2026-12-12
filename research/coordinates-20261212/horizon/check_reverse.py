"""Finite exact tests of REVERSE.md. No external dependencies.

Construct words with a prescribed terminal cancellation, perturb the
starting phase to make the terminal phase small but nonzero, and compute
the labels directly. Compare two lengths at each common clock precision.
"""

from dataclasses import dataclass
from fractions import Fraction
from itertools import product
from math import gcd


@dataclass
class Sample:
    length: int
    v: list[int]
    z: list[int]
    e: int
    numerator: int


def center(a: int, m: int) -> int:
    r = a % m
    return r if 2 * r <= m else r - m


def make(Q: int, b: int, t: tuple[int, ...], e: int, N: int) -> Sample:
    m, U = len(t), sum(t)
    r = U - e
    assert e < t[-1] and gcd(N, b) == 1 and 2 * abs(N) < b**r
    u = [sum(t[:i]) for i in range(m + 1)]
    x = []
    for i in range(m + 1):
        mod = b ** max(0, r - u[i])
        c = Fraction(center(pow(Q, -i, mod) * N, mod), mod)
        perturbation = Fraction(1, 4 * Q**i * b ** (U - u[i]))
        x.append(c - perturbation)
    assert all(2 * abs(y) <= 1 for y in x)
    assert 4 * Q**m * x[-1] == -1
    labels = []
    for i in range(m):
        a = Q * x[i + 1] - b ** t[i] * x[i]
        assert a.denominator == 1
        labels.append(int(a))
    assert 0 < abs(labels[-1]) < b ** t[-1]
    assert labels[-1] % b**e == 0 and labels[-1] % b ** (e + 1) != 0
    P = x[0] - Q**m * x[-1] / b**U
    assert P == -sum(Fraction(Q**i * labels[i], b ** u[i + 1]) for i in range(m))
    assert (P.numerator, P.denominator) == (N, b**r)
    v = [U - u[m - j] for j in range(m + 1)]
    z = [0]
    for j in range(1, m + 1):
        y = Q**j * x[-1] - b ** v[j] * x[m - j]
        assert y.denominator == 1
        z.append(int(y))
        assert z[j] == Q * z[j - 1] + b ** v[j - 1] * labels[m - j]
        assert 0 < abs(z[j]) <= b ** v[j]
        assert (Q ** (m - j) * z[j] + b**e * N) % b ** v[j] == 0
    return Sample(m, v, z, e, N)


def compare(Q: int, b: int, left: Sample, right: Sample) -> int:
    if left.length < right.length:
        left, right = right, left
    assert left.numerator == right.numerator
    max_L = min(left.v[-1], right.v[-1])
    h = left.length - right.length
    for L in range(1, max_L + 1):
        j = next(i for i, v in enumerate(left.v) if v >= L)
        k = next(i for i, v in enumerate(right.v) if v >= L)
        exponent = h + k - j
        a = b**right.e * Q ** max(exponent, 0) * left.z[j]
        c = b**left.e * Q ** max(-exponent, 0) * right.z[k]
        assert (a - c) % b**L == 0
        if exponent >= 0 and Q**exponent > abs(c):
            assert a != c
    return max_L


def run(d: int) -> None:
    b, Q = 5 - d, d**2
    alphabet = range(3) if d == 2 else range(2, 6)
    samples = comparisons = 0
    previous = {}
    for m in range(1, 5):
        for t in product(alphabet, repeat=m):
            for e in range(t[-1]):
                for N in (-5, -1, 1, 5):
                    if 2 * abs(N) >= b ** (sum(t) - e):
                        continue
                    sample = make(Q, b, t, e, N)
                    samples += 1
                    for other in previous.get(N, {}).values():
                        comparisons += compare(Q, b, sample, other)
                    previous.setdefault(N, {})[m] = sample
    print(f"d={d}, {samples} segments, {comparisons} two-word cut tests")


if __name__ == "__main__":
    run(2)
    run(3)
