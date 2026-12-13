"""Finite tests for MULTISCALE. No asymptotic claim is tested here."""

from cmath import exp
from fractions import Fraction
from math import tau
from random import Random


def inner(a, b):
    return sum(x.conjugate() * y for x, y in zip(a, b))


def norm(a):
    return inner(a, a).real


def add_rows(rows):
    return [sum(col) for col in zip(*rows)]


def branch_checks(rng):
    """A cyclic source with both branches, three nested depths and mixed weights."""
    m = 8 * 27
    depth = 3
    tolerance = 1e-8
    output = {}
    columns = {}
    for b in range(2):
        n = m * 3**b // 2
        phases = [exp(1j * tau * j / n) for j in range(n)]
        vector = [exp(1j * tau * rng.random()) / n for _ in range(n)]
        for k in range(1, depth + 1):
            period = 3 ** (k - 1)
            weights = [(1 + (i + b + k) % 7) / 8 for i in range(period)]
            for h in range(n):
                alpha = Fraction(h * 3**k, n) % 1
                key = b, k, alpha
                columns[key] = columns.get(key, 0) + n * abs(vector[h])**2
                row = output.setdefault(key, [0j] * m)
                for y in range(b, m, 2):
                    z = (3**b * y + b) // 2
                    row[y] += vector[h] * phases[z * h % n] * weights[y % period]

    pairs = shifts = 0
    for (b, k, alpha), row in output.items():
        assert norm(row) <= columns[b, k, alpha] + tolerance
        scalar = exp(1j * tau * float(3**b * alpha))
        for i, a in enumerate(row):
            assert abs(row[(i + 2 * 3**k) % m] - scalar * a) < tolerance
            shifts += 1
        for (c, l, beta), other in output.items():
            p = max(k, l)
            if b != c or (3**(p-k) * alpha - 3**(p-l) * beta) % 1:
                assert abs(inner(row, other)) < tolerance
                pairs += 1

    for k in range(2, depth + 1):
        differences = []
        for (b, level, alpha), row in output.items():
            if level != k:
                continue
            children = [w for (c, l, a), w in output.items()
                        if b == c and l == k - 1 and 3 * a % 1 == alpha]
            old = add_rows(children)
            assert abs(norm(old) - sum(map(norm, children))) < tolerance
            if 3**b * alpha % 1:
                differences.append([a - z for a, z in zip(row, old)])
        assert abs(sum(map(norm, differences)) - norm(add_rows(differences))) < tolerance
    print("Group shift checks:", shifts, "| mixed orthogonality checks:", pairs)


def center(v):
    return (v + Fraction(1, 2)) % 1 - Fraction(1, 2)


def code_checks(rng):
    """Exact integer relations, lifts and terminal error on varied level trees."""
    def angle(j, k):
        return center(2 * 3**k * t[j])

    def shift(v, j, k, small, down):
        c = 3 ** (k - small)
        lift = c * angle(j, small) - angle(j, k)
        assert lift.denominator == 1 and abs(lift) <= c + 1
        return (v + lift) / c if down else c * v - lift

    def decode(i, j, k, v):
        nonlocal blocks, switches
        if k > 4 and max(required[i:j]) <= k // 4 and rng.randrange(2):
            switches += 1
            w = shift(v, j, k, k // 4, True)
            w = decode(i, j, k // 4, w)
            return shift(w, i, k, k // 4, False)
        if j > i + 1 and rng.randrange(4):
            mid = (i + j) // 2
            return decode(i, mid, k, decode(mid, j, k, v))
        blocks += 1
        a = 2 ** (j - i)
        b = 3 ** sum(bits[i:j])
        carry = a * angle(i, k) - b * angle(j, k)
        assert carry.denominator == 1 and abs(carry) <= a + b
        small = Fraction(1, 4 * a * a)
        if max(abs(angle(i, k)), abs(angle(j, k))) < small:
            assert not carry
        return (b * v + carry) / a

    blocks = switches = 0
    for test in range(300):
        n = rng.randrange(1, 50)
        t = [Fraction(rng.randrange(10**8), 10**8)]
        bits = [rng.randrange(2) for _ in range(n)]
        required = [rng.choice([4, 4, 4, 16, 64]) if test % 2 else 4 for _ in range(n)]
        for b, k in zip(bits, required):
            lift = Fraction(rng.randrange(3**k), 3**k)
            t.append(((2 * t[-1] - lift) / 3**b) % 1)
        err = Fraction(1, 10**5)
        recovered = decode(0, n, 64, angle(n, 64) + err)
        assert recovered == angle(0, 64) + err * 3**sum(bits) / 2**n
    print("Decoded blocks:", blocks, "| scale switches:", switches)


if __name__ == "__main__":
    random = Random(237)
    branch_checks(random)
    code_checks(random)
