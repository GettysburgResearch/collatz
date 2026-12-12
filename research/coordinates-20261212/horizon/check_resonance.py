"""Check finite character identities in RESONANCE and sample the local limit.

Python 3.10+, standard library. Arithmetic checks are exact. The optional
floating profile illustrates finite n and is not a test of convergence.
"""

import cmath
import math
from fractions import Fraction
from itertools import product


def residue(x: Fraction, m: int) -> int:
    return x.numerator * pow(x.denominator, -1, m) % m


def check(d: int) -> int:
    b = 5 - d
    letters = (0, 1) if d == 2 else (1, 2, 3, 4)
    total = 0
    for n in range(1, 5):
        for word in product(letters, repeat=n):
            x, y = Fraction(0), Fraction(0)
            for t in reversed(word):
                c = t if d == 2 else 1
                x = (c + d * x) / b**t
            for t in word:
                c = t if d == 2 else 1
                y = (c + b**t * y) / d
            D, B = d**n, b**sum(word)
            assert x * B == y * D
            for k in (-19, -2, 0, 1, 3, 7, 23, 101):
                lhs = Fraction(residue(k * x, D), D)
                rhs = k * y / B - Fraction(residue(k * y, B), B)
                assert (lhs - rhs).denominator == 1
                total += 1
    return total


def profile(d: int, p: float, a: int, N: int = 512) -> None:
    """Evaluate sqrt(n) * muhat(a b^m/d^n) divided by the Gaussian factor.

    Arrays store frequencies a b^m for m from lo to hi inclusive. For d=3
    the geometric first-gap recursion is unfolded using one Bernoulli trial.
    Hitting the truncated lower end before completing the n letters costs
    at most Pr(S_n >= 2N) at nonnegative m, bounded by an exponential moment
    for these examples. For d=2 all needed entries are included.
    """
    b = 5 - d
    mean = p if d == 2 else 1 / p
    var = p * (1 - p) if d == 2 else (1 - p) / p**2
    lo = -N if d == 2 else -2 * N
    hi = math.ceil(mean * N + 3 * math.sqrt(N))
    mod = d**N
    residues = [a * pow(b, m, mod) % mod for m in range(lo, hi + 1)]
    f = [1 + 0j] * len(residues)
    for n in range(1, N + 1):
        D = d**n
        h = [0j] * len(f)
        for i in range(1, len(f)):
            theta = (residues[i - 1] % D) / D
            z = cmath.exp(2j * math.pi * theta)
            h[i] = (1 - p) * (f[i] if d == 2 else h[i - 1]) + p * z * f[i - 1]
        f = h
        if n >= 64 and n & (n - 1) == 0:
            vals = []
            for sign in (-1, 0, 1):
                m = round(mean * n + sign * math.sqrt(n * var))
                assert 0 <= m <= hi
                g = math.exp(-((m - mean * n) ** 2) / (2 * n * var))
                z = math.sqrt(n * 2 * math.pi * var) * f[m - lo] / g
                vals.append(f"{z.real:.6f}{z.imag:+.6f}i")
            print(d, p, a, n, *vals)


if __name__ == "__main__":
    print("Finite rational identities checked", check(2) + check(3))
    print("d p a n    below mean    at mean    above mean")
    for params in ((2, 0.25), (2, 0.60), (3, 0.75), (3, 0.90)):
        profile(*params, 1)
