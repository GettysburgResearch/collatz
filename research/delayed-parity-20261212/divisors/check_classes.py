"""Finite controls for CLASSES.md, using exact integers and rational numbers."""

from fractions import Fraction
from itertools import product
from math import factorial, prod

if not __debug__:
    raise RuntimeError("Run the finite checks with assertions enabled.")


def order(n, prime):
    assert n > 0
    val = 0
    while n % prime == 0:
        n //= prime
        val += 1
    return val


def coefficients(shifts, exponents, k, n):
    # Taylor expansion by multiplying all binomial series through order n.
    fs = [Fraction(1)] + [Fraction()] * n
    for z, e in zip(shifts, exponents):
        if not z or not e:
            continue
        gs = [Fraction(1)]
        for i in range(n):
            gs.append(gs[-1] * (e - i * k) * z / (k * (i + 1)))
        fs = [sum(fs[j] * gs[i - j] for j in range(i + 1)) for i in range(n + 1)]
    return fs


def bracket(W, shifts, exponents, k):
    h, Z = len(shifts), max(shifts)
    assert len(set(shifts)) == h and min(shifts) >= 0 and Z >= 1
    assert 0 < sum(exponents) and all(0 <= e < k for e in exponents)
    b, rem = divmod(sum(exponents), k)
    assert rem == 0
    B = h * Z
    assert W > 2 * (B * k) ** (2 * h) * factorial(2 * h)
    fs = coefficients(shifts, exponents, k, 2 * h)
    for n, f in enumerate(fs):
        assert abs(f) <= B ** n
        assert (k ** n * factorial(n)) % f.denominator == 0
    J = next(n for n in range(b + 1, 2 * h + 1) if fs[n])
    assert J <= b + h
    assert 2 * B ** (J + 1) * k ** J * factorial(J) < W
    assert 2 * B ** (b + 1) * k ** b * factorial(b) < W
    polynomial = sum(fs[n] * W ** (b - n) for n in range(b + 1))
    product_value = prod((W + z) ** e for z, e in zip(shifts, exponents))
    # The integral part of the polynomial approximation normally brackets
    # the root. If it is itself integral, use the sign of the first tail.
    left = polynomial.numerator // polynomial.denominator
    if polynomial.denominator == 1 and fs[J] < 0:
        left -= 1
    assert left ** k < product_value < (left + 1) ** k
    assert (product_value * polynomial.denominator ** k > polynomial.numerator ** k) == (fs[J] > 0)
    return J


def actual_path(word):
    h = len(word) + 1
    clocks = [0]
    carries = [0]
    for step in word:
        carries.append(3 * carries[-1] + 2 ** clocks[-1])
        clocks.append(clocks[-1] + step)
    L = clocks[-1]
    H = 64 * h * L
    modulus = 2 ** (L + 1)
    residue = ((2 ** L - carries[-1]) * pow(3 ** (h - 1), -1, modulus)) % modulus
    states = [2 ** H + residue]
    for step in word:
        num = 3 * states[-1] + 1
        assert order(num, 2) == step
        states.append(num >> step)
    W = 3 ** L * states[0]
    shifts = [3 ** (L - j) * c for j, c in enumerate(carries)]
    assert shifts == sorted(set(shifts))
    assert max(shifts) <= 6 ** L
    for j, (A, z, x) in enumerate(zip(clocks, shifts, states)):
        assert W + z == 2 ** A * 3 ** (L - j) * x
    return W, shifts, clocks, states


def main():
    # A pair of symmetric pairs kills the cubic term, with a quartic tail.
    assert bracket(2 ** 64, [0, 1, 2, 3], (1, 1, 1, 1), 2) == 4
    counts = {2: 0, 3: 0, 4: 0}
    cases = 0
    for word in product((1, 2), repeat=4):
        W, shifts, clocks, states = actual_path(word)
        vals = [order(x, 3) for x in states]
        L = clocks[-1]
        for k in counts:
            for es in product(range(k), repeat=len(states)):
                if not sum(es) or sum(es) % k:
                    continue
                cases += 1
                power2 = sum(a * e for a, e in zip(clocks, es))
                power3 = sum((L - j + vals[j]) * e for j, e in enumerate(es))
                assert sum(order(W + z, 2) * e for z, e in zip(shifts, es)) == power2
                assert sum(order(W + z, 3) * e for z, e in zip(shifts, es)) == power3
                if power2 % k == power3 % k == 0:
                    bracket(W, shifts, es, k)
                    counts[k] += 1
    assert all(counts.values())
    print("Checked", cases, "products on 16 odd trajectories and integer brackets", counts)


if __name__ == "__main__":
    main()
