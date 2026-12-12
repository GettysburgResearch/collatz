"""Exact cyclotomic checks for WIENER §§1,2,4.  Python stdlib only.

Use raw sums throughout (P multiplied by 2**(m/2)).  Test characters
of power-of-two order, arbitrary signed grades, and complex vectors
with integer real and imaginary parts.  No floating-point arithmetic.
This checks the finite identities, not a rate or convergence.
"""

from collections import Counter
from functools import lru_cache
from itertools import product


def roots(coeff, order):
    """Canonical coefficients at zeta_order using X**(order/2) = -1."""
    half = order // 2
    assert order >= 2 and order & (order - 1) == 0
    result = [0] * half
    for exponent, value in coeff.items():
        sign = (-1) ** ((exponent % order) // half)
        result[exponent % half] += sign * value
    return result


def shortcut(x, m):
    q = 0
    for _ in range(m):
        if x % 2:
            x = 3 * x + 1
            q += 1
        x //= 2
    return q, x


@lru_cache(None)
def words(m):
    table = []
    for word in product((0, 1), repeat=m):
        c = 0
        for j, bit in enumerate(word):
            if bit:
                c = 3 * c + 2**j
        table.append((sum(word), c))
    return table


def row(m, grade, vector, char, order):
    """Raw W coefficients.  Vector represented by pairs of integers."""
    result = Counter()
    for q, c in words(m):
        p = grade + q
        a, b = vector.get(p, (0, 0))
        j = char * pow(3, -p, order) * c % order
        if a:
            result[j] += a
        if b:
            result[(j + order // 4) % order] += b
    return result


def norm_squared(poly, order):
    result = Counter()
    for i, a in poly.items():
        for j, b in poly.items():
            result[(i - j) % order] += a * b
    return result


def energy(m, vector, order_u, u, shifts):
    """Check the exact polarized identity with the translated vector."""
    size = 2**m
    order = size * order_u
    value = {d: Counter() for d in shifts}
    for t in range(size):
        char = u + order_u * t
        for e in range(min(vector) - m, max(vector) + 1):
            w = row(m, e, vector, char, order)
            for exponent, coeff in norm_squared(w, order).items():
                for d in shifts:
                    l = (exponent - d * char * pow(3, -e, order)) % order
                    value[d][l] += coeff
    norm = sum(a * a + b * b for a, b in vector.values())
    assert roots(value[0], order) == [norm * size**2] + [0] * (order // 2 - 1)
    for d in shifts:
        expected = Counter()
        for r in range(size):
            q, x = shortcut(r, m)
            q2, y = shortcut(r + d, m)
            for p, (a, b) in vector.items():
                p2 = p + q2 - q
                c, g = vector.get(p2, (0, 0))
                h = x * pow(3, -p, order_u) - y * pow(3, -p2, order_u)
                exponent = u * h * size
                expected[exponent] += size * (a * c + b * g)
                expected[exponent + order // 4] += size * (b * c - a * g)
        assert roots(value[d], order) == roots(expected, order)


def composition(m, n, char, order):
    """Check the lift order and grade summation in matrix composition."""
    for e in (-2, 0, 3):
        for p in range(e, e + m + n + 1):
            direct = row(m + n, e, {p: (1, 0)}, char, order)
            via = Counter()
            for j in range(e, e + m + 1):
                first = row(m, e, {j: (1, 0)}, char, order)
                last = row(n, j, {p: (1, 0)}, char * 2**m, order)
                for i, a in first.items():
                    for l, b in last.items():
                        via[(i + l) % order] += a * b
            assert via == direct


def parity(m):
    size = 2**m
    order = 2 * size
    for k in range(order):
        direct = [Counter() for _ in range(m + 1)]
        for x in range(order):
            q, y = shortcut(x, m)
            direct[q][-k * x % order] += (-1) ** y
        for q in range(m + 1):
            predicted = row(m, 0, {q: (2, 0)}, k, order) if k % 2 else {}
            assert roots(direct[q], order) == roots(predicted, order)


if __name__ == "__main__":
    for m in range(1, 8):
        parity(m)
    for m, n in product(range(5), repeat=2):
        for k in (1, 10, 37):
            composition(m, n, k, 512)
    for m in range(1, 6):
        for vector in ({0: (1, 0)}, {-3: (2, 1), -2: (0, 4), 1: (3, -2)}):
            for u in (0, 1, 2, 5):
                energy(m, vector, 8, u, (-33, -2, 0, 1, 3, 17, 71))
    print("Exact terminal Fourier, composition and polarized energy checks passed.")
