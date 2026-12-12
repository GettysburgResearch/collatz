"""Rational polynomial and logarithm certificates for BIAS.md."""

from fractions import Fraction as Q
from math import comb


def require(condition, context):
    if not condition:
        raise ArithmeticError(context)


beta = Q(".1614")
kappa = Q(1, 7)
lam = Q(7, 8)


def P(x):
    return (2325 * x**2 + 810 * x**3 + 400 * x**4) / 100000


def V(x):
    return (2325 * x**2 + 475 * x**3 + 200 * x**4) / 100000


def V2(x):
    return (4650 + 2850 * x + 2400 * x**2) / 100000


def line(d):
    return (2600 * d - 613) / 100000


def first_poly(d):
    return ((2 * (kappa + line(d))**2 - beta**2) * (1 - beta**2 * d)
            - beta**4 * (1 - d))


def second_poly(d):
    return first_poly(d)**2 - beta**4 * (1 - beta**2) * d * (1 - beta**2 * d)


def budget(u, r, endpoint):
    v2 = endpoint * u**2
    d = 2 * u - u**2 + v2
    return (P(r) / 2 - line(d) * r +
            (1 + kappa * r) * (2 * V(u) + V2(u) * v2) / (4 * (1 + beta - kappa)))


def bernstein(samples):
    """Convert samples at i/n to degree-n Bernstein coefficients."""
    n = len(samples) - 1
    matrix = []
    for i, v in enumerate(samples):
        require(isinstance(v, Q), "nonrational input")
        x = Q(i, n)
        matrix.append([comb(n, j) * x**j * (1 - x)**(n - j)
                       for j in range(n + 1)] + [v])
    for j in range(n + 1):
        pivot = matrix[j][j]
        matrix[j] = [x / pivot for x in matrix[j]]
        for i in range(n + 1):
            if i != j:
                a = matrix[i][j]
                matrix[i] = [x - a * y for x, y in zip(matrix[i], matrix[j])]
    return [row[-1] for row in matrix]


def split(values):
    """de Casteljau subdivision at 1/2."""
    left, right = [], []
    while values:
        left.append(values[0])
        right.append(values[-1])
        values = [(a + b) / 2 for a, b in zip(values, values[1:])]
    return left, right[::-1]


def transpose(rows):
    return list(zip(*rows))


def verify(rows, depth=0):
    if all(v >= 0 for row in rows for v in row):
        return 1
    require(depth < 16, ("negative coefficient", depth, rows))
    # If rows have length one, alternate axes as in the 2D case.
    return sum(verify(transpose(half), depth + 1) for half in
               zip(*(split(row) for row in rows)))


def univariate(fn, degree):
    return verify([bernstein([fn(Q(i, degree)) for i in range(degree + 1)])])


def bivariate(endpoint):
    # Degrees are at most four separately in u and in r.
    rows = [bernstein([budget(Q(i, 4), Q(j, 4), endpoint) for j in range(5)])
            for i in range(5)]
    return verify([bernstein(col) for col in transpose(rows)])


def scalar_checks():
    require(Q(9, 8)**7 > 2, "binomial range")
    require(Q(21, 32) - Q(7, 128 * 8) > Q(649, 1000), "Taylor")
    require(kappa + line(Q(0)) > 0 and kappa < beta < Q(1, 2), "signs")
    coeff = [Q(1)]
    for i in range(1, 9):
        coeff.append(coeff[-1] * (Q(8, 7) - i + 1) / i)

    def lower(x):
        z = sum(coeff[2 * i] * x**i for i in range(1, 5))
        return Q(7, 4) * z + Q(649, 1000) * z**2 - kappa * x - P(x)

    return (univariate(lower, 8),
            univariate(lambda x: P(x) - (1 + kappa * x + P(x)) * V(x), 8),
            univariate(first_poly, 3), univariate(second_poly, 6),
            bivariate(0), bivariate(1))


def ln_bounds(x):
    require(x >= 1, "log argument")
    w = (x - 1) / (x + 1)
    lo = 2 * sum(w**j / j for j in range(1, 65, 2))
    return lo, lo + 2 * w**65 / (65 * (1 - w**2))


def log_bounds(x):
    require(isinstance(x, Q), "log type")
    lo, hi = ln_bounds(x)
    a, b = ln_bounds(Q(2))
    return lo / b, hi / a


def ceiling(x):
    return -((-x.numerator) // x.denominator)


def logs(shortened=False):
    z1, z2 = Q(".6531088"), Q(".6232118")
    if shortened:
        z1, z2 = Q(".64616289"), Q(".61584517")
    eps = Q(1, 10**7)
    g0, g1 = log_bounds(Q(3))
    a0, a1 = 1 / g1, 1 / g0
    lo, hi = log_bounds((1 + beta) / (1 - beta))
    scale = 2 - 2 * lam + log_bounds(1 / (1 - beta))[1]
    A1 = log_bounds(1 / (1 - z1))[1]
    A2lo, A2hi = log_bounds(1 / (1 - z2))
    B1 = log_bounds(z1 / (1 - z1))[0]
    B2 = log_bounds(z2 / (1 - z2))[0]
    cL = lam * A2hi - a0 * lo + (3 + a1 * hi) * eps
    cp = lam * (A1 - A2lo - a0 * B2) + a1 * hi
    cv = scale - lam * a0 * B1
    if shortened:
        u, v = Q("1.01944"), Q("1.03099")
        require(u**36 < 2 and v**36 > 3 and 1 - z2 + z2 * v < u, "suffix tilt")
        scale_min = 2 - 2 * lam + log_bounds(1 / (1 - beta))[0]
        r = lam / 36
        require(scale_min - a1 * hi - (1 - lam) > r, "shortening")
        cL, cp, cv = cL + r, cp - r, cv - r
    require(cL < (Q(".93560") if shortened else Q(".93574"))
            and cp < 0 and cv < 0, "margin")
    return tuple(ceiling(x * 10**9) for x in (cL, cp, cv))


if __name__ == "__main__":
    print("Bernstein pieces", scalar_checks())
    print("upper bounds in billionths", logs())
    print("shortened upper bounds in billionths", logs(shortened=True))
