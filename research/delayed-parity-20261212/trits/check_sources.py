"""Exact controls for unknown starting phases, raw sources and lift sums."""

from collections import Counter
from fractions import Fraction
from itertools import product
from random import Random


def require(ok):
    if not ok:
        raise AssertionError("source control failed")


def center(x, m):
    return (x + m // 2) % m - m // 2


def encode():
    rng = Random(517)
    block = 8
    a, b = 8, 50
    count = 0
    for R in range(3, 42, 2):
        for start in range(1, R):
            grades = [(0, 1, 2, 0)[(start + i) % 4] for i in range(b)]
            y = center(start, R)
            q = 0
            jumps = []
            for i, r in enumerate(grades):
                modulus = R * 3**q
                options = [center(block * y + k * modulus, modulus * 3**r)
                           for k in range(3**r)]
                z = rng.choice(options)
                letter, rem = divmod(z - block * y, modulus)
                require(rem == 0)
                if i >= a and letter:
                    jumps.append((i, letter, q))
                y = z
                q += r
            require(R * 3**q < block**(b-a))
            approx = -R * sum((Fraction(letter * 3**u, block**(i-a+1))
                               for i, letter, u in jumps), Fraction())
            first = round(approx)
            require(first * pow(block, -a, R) % R == start)
            require((first - approx) * block**(b-a) == y)
            count += 1
    return count


def affine(bits):
    grade = d = 0
    for i, bit in enumerate(bits):
        if bit:
            d = 3 * d + 2**i
            grade += 1
    return grade, d


def inverse_rows():
    rows = 0
    for n in range(1, 7):
        words = [affine(bits) for bits in product(range(2), repeat=n)]
        for R in (1, 3, 5, 9, 15):
            for y in range(1, 35):
                via_words = Counter()
                for grade, d in words:
                    value, rem = divmod(2**n * y - d, 3**grade)
                    if rem == 0:
                        require(value > 0)
                        via_words[grade, value % R] += 1
                old = [(y, 0)]
                for _ in range(n):
                    old = ([(2 * z, grade) for z, grade in old] +
                           [((2 * z - 1) // 3, grade + 1)
                            for z, grade in old if z % 3 == 2])
                require(via_words == Counter((grade, x % R) for x, grade in old))
                for grade in range(n + 1):
                    K = 3**grade
                    lifts = Counter((d * pow(2, -n, K*R)) % (K*R)
                                    for q, d in words if q == grade)
                    require(sorted(via_words[grade, a] for a in range(R)) ==
                            sorted(lifts[(y + i*K) % (K*R)] for i in range(R)))
                    rows += 1
    return rows


def characters():
    total = forms = 0
    for grades in ((0, 1, 1), (1, 1, 0), (1, 2), (2, 1), (1, 1, 1)):
        base = 4
        K = 3**sum(grades)
        l = len(grades)
        lists = [[d for g, d in map(affine, product(range(2), repeat=2)) if g == r]
                 for r in grades]
        for R in (3, 5, 9, 15):
            N = R * K
            inv = pow(base, -1, N)
            digits = list(product(*lists))
            points = []
            for d in digits:
                y = 2
                for r, c in zip(grades, d):
                    y = inv * (3**r * y + c) % N
                points.append(y)
            paths = set()
            for freq in range(N):
                if freq % R == 0:
                    continue
                x = (freq * pow(inv, l+1, N) * K) % N
                require(x != 0 and x % K == 0)
                phases = []
                for i, r in enumerate(grades):
                    z = freq * pow(inv, l-i, N) * 3**sum(grades[i+1:]) % N
                    require((base*x - 3**r*z) % N == 0)
                    phases.append(z)
                    x = z
                paths.add(tuple(phases))
                for d, y in zip(digits, points):
                    exponent = sum(u*c for u, c in zip(phases, d))
                    require((exponent + 2*freq*pow(inv, l, N)*K - freq*y) % N == 0)
                total += 1
            require(len(paths) == K*(R - 1))
            # Parseval and the high-character sum by finite orthogonality.
            fine = Counter(points)
            coarse = Counter(z % K for z in points)
            lhs = sum((N*fine[z] - K*coarse[z % K])**2 for z in range(N))
            rhs = sum(N * (y == z) - K * ((y-z) % K == 0)
                      for y, z in product(points, repeat=2))
            require(lhs == N * rhs)
            forms += 1
    return total, forms


if __name__ == "__main__":
    lifts, forms = characters()
    print(f"trit sources: {encode()} decoded phases, {inverse_rows()} inverse rows,"
          f" {lifts} Fourier lifts, {forms} Parseval identities")
