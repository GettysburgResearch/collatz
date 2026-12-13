"""Exact finite tests of the three-block and signed-complement formulas."""

from collections import Counter
from itertools import product


def tape(x, n):
    bits = []
    for _ in range(n):
        bits.append(x % 2)
        x = (3 * x + 1) // 2 if x % 2 else x // 2
    return bits


def prefix(bits, depth):
    modulus = 2**depth
    x = q = 0
    for i, b in enumerate(bits):
        q += b
        x -= b * 2**i * pow(3, -q, modulus)
    return x % modulus


def test_blocks():
    checks = 0
    for n in range(3, 11):
        for x in range(2**n):
            w = tape(x, n)
            for m in range(1, n - 1):
                for t in range(1, n - m):
                    k = n - m - t
                    l, q = sum(w[:m]), sum(w[m:m+t])
                    y = prefix(w[:m], n)
                    y += 2**m * pow(3, -l, 2**n) * prefix(w[m:m+t], t + k)
                    y += 2**(m+t) * pow(3, -l-q, 2**n) * prefix(w[m+t:], k)
                    assert (x - y) % 2**n == 0
                    checks += 1
    return checks


def test_three():
    cases = 0
    for n in range(1, 6):
        modulus = 2**n
        q = [sum(tape(x, n)) for x in range(modulus)]
        for a, b in [(1, 1), (-1, 3), (7, -5)]:
            exact = Counter()
            signed = Counter()
            for x, y, z in product(range(modulus), repeat=3):
                exact[(a * x + b * y + z) % modulus, q[x], q[y], q[z]] += 1
                v = z - a * x - b * y
                signed[z, q[x], q[y], sum(tape(v, n))] += 1
            assert signed == exact
            cases += modulus
    return cases


if __name__ == "__main__":
    print(f"{test_blocks()} block identities and {test_three()} constrained distributions")
