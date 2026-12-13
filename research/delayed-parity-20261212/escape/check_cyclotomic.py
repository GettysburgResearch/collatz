"""Finite checks for CYCLOTOMIC.md. These do not prove the asymptotics."""

from fractions import Fraction
from math import gcd, log2, pi


def check(value):
    if not value:
        raise ValueError("failed finite check")


def determinant(matrix):
    """Bareiss elimination, with row exchange."""
    a = [list(row) for row in matrix]
    n = len(a)
    sign = 1
    last = 1
    for i in range(n - 1):
        j = next((j for j in range(i, n) if a[j][i] != 0), n)
        if j == n:
            return 0
        if i != j:
            a[i], a[j] = a[j], a[i]
            sign *= -1
        for r in range(i + 1, n):
            for s in range(i + 1, n):
                q, rem = divmod(a[i][i] * a[r][s] - a[r][i] * a[i][s], last)
                check(rem == 0)
                a[r][s] = q
        last = a[i][i]
    return sign * a[-1][-1]


def profile(n, d, m):
    return sum(max(0, n - m * (j + d * ((j + 1) // 2))) for j in range(1, n))


def check_integer_examples():
    # Test the two divisors in §§3–4 on the matrix of v, without any
    # binary specialization. Common prime factors are multiplied.
    checked = 0
    for q in (2, 3, 4, 7):
        phi = {}
        for m in range(1, 19):
            value = q**m - 1
            for r in range(1, m):
                if not m % r:
                    value, rem = divmod(value, phi[r])
                    check(rem == 0)
            phi[m] = value
        for d in range(1, 6):
            z = [q * 3 + i + 1 for i in range(d)]
            for shift in (0, 2):
                v = [7]
                for j in range(1, 40):
                    v.append(q**j * v[-1] - sum((i + 1) * t**j for i, t in enumerate(z)))
                for n in (4, 7, 11, 15, 18):
                    mat = [[v[shift + i + j] for i in range(n)] for j in range(n)]
                    det = determinant(mat)
                    check(det != 0)
                    u = 0
                    for i in range(n):
                        l = min(i // d, (n - 1) // (d + 1))
                        u += l * (shift + n - 1) - l * (l - 1) // 2 - d * l * (l + 1) // 2
                    divisor = q**u
                    for m in range(1, n + 1):
                        divisor *= phi[m] ** profile(n, d, m)
                        if d == 1:
                            # KRVZ (4.1)
                            check(profile(n, 1, m) == sum(
                                (i + m) // (3 * m) + i // (3 * m) for i in range(n)))
                    check(det % divisor == 0)
                    checked += 1
    return checked


def branch(exponents):
    slope, bias = Fraction(1), Fraction(0)
    for a in reversed(exponents):
        slope, bias = (2**a * slope) / 3, (2**a * bias - 1) / 3
    return slope, bias / (1 - slope)


def v2(x):
    check(x)
    return (x.numerator & -x.numerator).bit_length() - (
        x.denominator & -x.denominator).bit_length()


def check_example():
    blocks = [[1] * 6, [1] * 4 + [2], [2] + [1] * 4]
    pins = [branch(a)[1] for a in blocks]
    check(len(set(pins)) == 3)
    c = [pins[(i + 1) % 3] - pins[i] for i in range(3)]
    z = []
    q = Fraction(1)
    for a in blocks:
        q *= branch(a)[0]
        z.append(q)
    check(q == Fraction(2**18, 3**16))
    # Use finite complete macroblocks to obtain a rational source.
    k = 32
    y = Fraction(1)
    for t in reversed(range(1, k + 1)):
        for a in reversed(blocks):
            u, p = branch(a)
            y = p + (y - p) * u**t
    x = y - pins[0]
    check(x == sum(q**(j * (j - 1) // 2) * sum(a * b**j for a, b in zip(c, z))
                   for j in range(k + 1)) + q**(k * (k + 1) // 2) * (1 - pins[0]))
    shift = 2 * max(abs(v2(a)) for a in c) + 2
    w = [x]
    for j in range(1, shift + 18):
        w.append((w[-1] - sum(a * b**j for a, b in zip(c, z))) / q**j)
    for n in range(1, 8):
        weights = [
            (v2(b * q**j), v2(a * b**(j + 1) * q**(j * (j + 1) // 2) * (b * q**j)**shift))
            for j in range(n) for a, b in zip(c, z)
        ]
        check(all(a < aa and g < gg for (a, g), (aa, gg) in zip(weights, weights[1:])))
        expected = sum(g + 2 * (n - i - 1) * a for i, (a, g) in enumerate(weights[:n]))
        den = 1
        for v in w[shift:shift + 2*n - 1]:
            den = den * v.denominator // gcd(den, v.denominator)
        mat = [[int(w[shift + i + j] * den) for j in range(n)] for i in range(n)]
        check(v2(determinant(mat)) - n * v2(den) == expected)


def cutoffs(d):
    b = (2*d+1)/(6*d*d)
    e = (2*d+3)/(6*(d+1)**2)
    # Floating orientation only, with the tail of C_d at most 1/(pi^2*100000).
    c = sum(1/(j+d*((j+1)//2))**2 for j in range(1, 100001)) / pi**2
    return ((2/3-e)*log2(3)/(2/3+b), (2/3-e-c)*log2(3)/(2/3+b))


if __name__ == "__main__":
    print("integer determinant checks", check_integer_examples())
    check_example()
    print("binary source checks passed")
    for d in range(2, 6):
        print(d, *(round(t, 5) for t in cutoffs(d)))
