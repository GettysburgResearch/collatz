"""Exact finite incoming tree checks for WEYL.md. Run with assertions."""

from fractions import Fraction as F


def step(x):
    return ((3 if x % 2 else 1) * x + x % 2) // 2


def residue(z):
    z = F(z)
    return z.numerator * pow(z.denominator, -1, 3) % 3


def incoming(y):
    yield 2 * y, F(1, 2)
    if y % 3 == 2:
        yield (2 * y - 1) // 3, F(3, 2)


def check(jmax, depth):
    modulus = 3 ** (depth + 1)
    # Choose the two prescribed congruences and a large common scale.
    x0 = modulus * ((-pow(modulus, -1, 2**jmax)) % (2**jmax) + 2**(3 * jmax + 100))
    assert x0 % modulus == 0 and (x0 + 1) % (2**jmax) == 0

    amplitudes = {}
    boundary = {}
    observed = set()
    x = x0
    for j in range(jmax + 1):
        y = F(3, 2)**j - 1
        assert x == F(3, 2)**j * (x0 + 1) - 1
        assert j == jmax or x % 2 == 1
        assert (F(x) - y).numerator % modulus == 0
        jobs = [(x, y, F(2, 3)**j, 0, 0)]
        while jobs:
            u, z, f, k, q = jobs.pop()
            assert u not in observed and u > 10**6
            observed.add(u)
            if k >= j:
                assert z >= 0 and z.denominator == 1
            if k == j:
                # Formula (3) and the negative tree interpretation.
                m = 3**(j - q) - int(z)
                assert 1 <= m <= 2**(j - q)
                v = -m
                for _ in range(j):
                    assert v != -1
                    v = step(v)
                assert v == -1
            if k > depth:
                boundary[u] = f
                continue
            amplitudes[u] = f
            assert residue(z) == u % 3
            for child, weight in incoming(u):
                assert step(child) == u
                if k == 0 and child % 2:
                    assert j > 0 and child in amplitudes
                    continue
                label = (2 * z - child % 2) / (3 if child % 2 else 1)
                jobs.append((child, label, f * weight, k + 1, q + child % 2))
        terminal = x
        x = step(x)
    assert x not in observed

    # Recompute all sites of Vf-f directly from the positive support,
    # independent of the depth and spine annotations.
    residual = {u: -v for u, v in amplitudes.items()}
    for y, v in amplitudes.items():
        for child, weight in incoming(y):
            residual[child] = residual.get(child, F(0)) + weight * v
    residual = {u: v for u, v in residual.items() if v}
    assert residual == {**boundary, terminal: -F(2, 3)**jmax}
    mass = sum(v * v for v in amplitudes.values())
    error = sum(v * v for v in residual.values())
    assert error == F(2, 3)**(2 * jmax) + sum(v * v for v in boundary.values())
    return len(amplitudes), len(boundary), error / mass


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions required")
    for jmax, depth in [(4, 8), (8, 12), (12, 18), (16, 24)]:
        size, omitted, ratio = check(jmax, depth)
        print(jmax, depth, size, omitted, "relative residual squared %.8g" % float(ratio))
