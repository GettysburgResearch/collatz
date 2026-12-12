"""Finite independent checks of the arithmetic in SPARSE.md and SUM.md.

The equalities below are exact integer tests except for trigonometric
mask bounds and comparisons. No asymptotic estimate is tested here.
"""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import cos, fsum, pi, prod


def require(condition: bool) -> None:
    if not condition:
        raise ArithmeticError("failed lift test")


def branches(d: int, t: int) -> tuple[int, int]:
    return (4, 3**t) if d == 2 else (3**t, 4)


def center(x: Fraction) -> Fraction:
    t = x % 1
    return t - 1 if t > Fraction(1, 2) else t


def pairs(bits: tuple[int, ...]) -> tuple[int, ...]:
    return tuple(bits[i] + bits[i + 1] for i in range(0, len(bits), 2))


def forward(d: int, bits: tuple[int, ...]) -> int:
    """Original one-letter formulas, first letter outermost."""
    modulus = 2 ** len(bits) if d == 2 else 3 ** sum(bits)
    x = 0
    for bit in reversed(bits):
        if d == 2:
            x = (bit + 2 * x) * pow(3, -bit, modulus) % modulus
        else:
            x = (bit + 3**bit * x) * pow(2, -1, modulus) % modulus
    return x


def num_energy(counts: Counter, N: int, m: int) -> int:
    """N times the exact count of collisions of m-term sums modulo N."""
    sums = Counter({0: 1})
    for _ in range(m):
        new = Counter()
        for s, a in sums.items():
            for x, b in counts.items():
                new[(x + s) % N] += a * b
        sums = new
    return N * sum(t * t for t in sums.values())


def check_lift(d: int, clocks: tuple[int, ...], counts: Counter) -> int:
    qs, ms = zip(*(branches(d, t) for t in clocks))
    N, M = prod(qs), prod(ms)
    prev = N // qs[-1]
    masks = {1: [], 2: [], 4: []}
    # Sum lifts indexed by the final phase, independently of the bit words.
    for k in range(N):
        P, R, phase = N, M, 0
        product_mask = bound = 1.0
        for q, u, t in zip(reversed(qs), reversed(ms), reversed(clocks)):
            P //= q
            digit = (k * P * pow(R, -1, N)) % N
            R //= u
            new = (k * P * pow(R, -1, N)) % N
            require((u * digit - new) % N == 0)
            require((q * new - u * phase) % N == 0)
            if t == 1:
                product_mask *= cos(pi * digit / N) ** 2
                bound *= cos(pi * min(new, N - new) / (u * N)) ** 2
            phase = new
        require(phase == k)
        require(product_mask <= bound + 1e-13)
        if k % qs[-1]:
            for m in masks:
                masks[m].append(product_mask**m)
    for m, values in masks.items():
        delta = num_energy(counts, N, m) - num_energy(counts, prev, m)
        require(delta >= 0 and len(values) == N - prev)
        # Compare the exact energy increment to the computed mask sum.
        exact = Fraction(delta, sum(counts.values()) ** (2 * m))
        require(abs(float(exact) - fsum(values)) <= 1e-9 * (1 + N))
    return N


def all_paths(d: int, x: Fraction, depth: int):
    """Exhaustive construction by local labels, even from nonzero phases."""
    if depth == 0:
        yield (), (), 1, 1, x
        return
    for t in range(3):
        q, m = branches(d, t)
        for j in range(q):
            y = center((m * x + j) / q)
            a = q * y - m * x
            require(a.denominator == 1)
            for tt, aa, P, R, z in all_paths(d, y, depth - 1):
                yield (t,) + tt, (int(a),) + aa, q * P, m * R, z


def check_disagreement(d: int) -> int:
    checked = 0
    for x in (Fraction(0), Fraction(1, 2), Fraction(-3, 11)):
        paths = list(all_paths(d, x, 2))
        for (t, a, P, R, z), (t1, a1, P1, R1, z1) in product(paths, repeat=2):
            if t[0] != t1[0] or a[0] == a1[0]:
                continue
            q, m = branches(d, t[0])
            Rstar = max(R, R1)
            require(Rstar % R == 0 and Rstar % R1 == 0)
            Y = P * (Rstar // R) * z - P1 * (Rstar // R1) * z1
            require(Y.denominator == 1 and int(Y) % q != 0)
            delta = a[0] - a1[0]
            require(Y == (Rstar // m) * delta + q * (
                (Rstar // R) * a[1] - (Rstar // R1) * a1[1]))
            checked += 1
    return checked


if __name__ == "__main__":
    for d in (2, 3):
        total = 0
        for n in range(1, 5):
            tables = {}
            for bits in product((0, 1), repeat=2 * n):
                tables.setdefault(pairs(bits), Counter())[forward(d, bits)] += 1
            for t, counts in tables.items():
                total += check_lift(d, t, counts)
        print(f"d={d}, {total} lifted paths, {check_disagreement(d)} first disagreements")
