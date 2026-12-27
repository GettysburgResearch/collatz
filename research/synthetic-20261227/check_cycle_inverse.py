"""Independent finite controls for CycleInverse.md. Python 3.10 or later."""

from fractions import Fraction
from itertools import accumulate, product
from math import gcd, lcm

from check_cycle_layers import (
    bezout, check, determinant, divisors, evaluate, layer_modulus, normal_form, phi,
)


def times(P, Q):
    return [(a * b, i + j, k + l) for a, i, k in P for b, j, l in Q]


def restrict(P, g, q, w):
    poly = (-1,) + (0,) * (g - 1) + (1,)
    return normal_form(P, poly, g, q, w)


def chron(word, a, b, shift):
    p, A = len(word), sum(word)
    g = gcd(p, A)
    q, e = p // g, A // g
    v, w = bezout(q, e)
    v, w = v + e * shift, w - q * shift
    ell = lambda i: i * e // q
    S = list(accumulate(word, initial=0))
    K = [S[i] - ell(i) for i in range(p)]
    K = [k - min(K) for k in K]
    L = max(K)
    k, h = e * b - q * a, v * b + w * a
    X = [(1, q - 1 - i * e % q, v * i + w * ell(i)) for i in range(p)]
    B = [(2 ** K[i], u, z) for i, (_, u, z) in enumerate(X)]
    T = [(1, e, -v)]
    G = [(2 ** a, max(k, 0), 0), (-3 ** b, max(-k, 0), h)]
    J = [(1, e * b, -v * b), (-3 ** b, 0, 0)]
    check(restrict(G, g, q, w) ==
          restrict(times(J, [(1, max(-k, 0), h)]), g, q, w), ("G", word, a, b))
    den = 2 ** (b * A) - 3 ** (b * p)
    R = []
    for i, t in enumerate(X):
        old = X[i - 1]
        check(restrict(times(T, [t]), g, q, w) ==
              restrict([(1 << (ell(i) - ell(i - 1)), *old[1:])], g, q, w),
              ("T", word, i))
        # Finite geometric inverse from T^(bp)=2^(bA).
        num = sum(3 ** (b * (p - j - 1)) *
                  2 ** (K[(i + j * b) % p] + ell(i + j * b) - ell(i))
                  for j in range(p))
        R.append((Fraction(num, den), *t[1:]))
        check((num & -num) == 1 << K[i], ("valuation", word, i))
        # Clear denominators and raise to q to avoid numerically approximating roots.
        check((num * 3 ** b + 2 ** (L + 1) * den) ** q >=
              (2 ** (b * e)) * num ** q, ("real upper bound", word, i))
        if K[i] == L:
            m = R[-1][0].denominator
            check(m * num >= den * 2 ** L, ("necessary denominator", word, i))
    check(restrict(times(J, R), g, q, w) == restrict(B, g, q, w),
          ("inverse", word, a, b))
    return p


def split(d, alpha, nu, xi, q, e, a, b, shift):
    v, w = bezout(q, e)
    v, w = v + e * shift, w - q * shift
    k, h = e * b - q * a, v * b + w * a
    check(k and k % 2 == 0 and h % 2 == 1, ("parity", d, k, h))
    kp, km = max(k, 0), max(-k, 0)
    mod = layer_modulus(d, q, e)
    z = (pow(2, e, mod) * pow(3, -q, mod)) % mod
    u = (pow(2, v, mod) * pow(3, w, mod)) % mod
    H, W, factors = [], [], []
    f = len(phi(d)) - 1
    # No U reduction in these factor comparisons.
    nf = lambda poly: normal_form(poly, phi(d), d, abs(k) + 1, 0)
    check(nf(times(xi, xi)) == nf([(2 ** alpha * 3 ** nu, 0, 1)]),
          ("square root", d))
    for s in (1, -1):
        H.append([(2 ** ((a + alpha) // 2), kp // 2, 0)] +
                 times(xi, [(s * 3 ** ((b - nu) // 2), km // 2, (h - 1) // 2)]))
        W.append([(2 ** ((e + alpha) // 2), 0, 0)] +
                 times(xi, [(s * 3 ** ((q - nu) // 2), 0, 0)]))
        matrix = [nf(times(W[-1], [(1, 0, i)]))[:f] for i in range(f)]
        norm = abs(determinant(matrix))
        odd_norm = norm // (norm & -norm)
        factor = gcd(mod, evaluate(W[-1], u, z, mod))
        check(factor == odd_norm, ("index", d, e, q))
        check(evaluate(H[-1], u, z, factor) == 0, ("projection", d, k, s))
        factors.append(factor)
    check(factors[0] * factors[1] == mod, ("factorization", d, q, e))
    check(nf(times(*H)) == nf([(2 ** (a + alpha), kp, 0),
                                (-2 ** alpha * 3 ** b, km, h)]), ("H", d))
    check(nf(times(*W)) == nf([(2 ** (e + alpha), 0, 0),
                                (-2 ** alpha * 3 ** q, 0, 1)]), ("W", d))
    return k > 0


def determinant_denominator(q, e, g, m, r, s):
    # V=(U-Z^m)^r. Build its inverse explicitly in the global rational ring.
    # This example uses genuinely different coefficients in different projections.
    _, w = bezout(q, e)
    n = q * g
    V = [(1, 1, 0), (-1, 0, m)]
    inverse = [(Fraction(1, 2 ** g - 1), n - 1 - j, m * j) for j in range(n)]
    A = [(1, s, 0)]
    R = [(Fraction(1, 2), q - s, w)] if s else [(1, 0, 0)]
    for _ in range(r):
        A = times(A, V)
        R = times(R, inverse)
    check(restrict(times(A, R), g, q, w) == [1] + [0] * (n - 1), "inverse V")
    denominator = lcm(*(c.denominator for c in restrict(R, g, q, w)))
    prod = 1
    for d in divisors(g):
        J = [(1, 0, m * q), (-2, 0, -w)]
        columns = [normal_form(times(J, [(1, 0, i)]), phi(d), d, 1, w)
                   for i in range(len(phi(d)) - 1)]
        prod *= abs(determinant(columns)) ** r
    check(prod <= 3 ** (g * r) and (2 * g * prod) % denominator == 0,
          ("determinants", q, g, m, s))


def main():
    words = [word for n in range(1, 6) for word in product(range(1, 5), repeat=n)
             if 2 ** sum(word) > 3 ** n]
    cells = 0
    for i, word in enumerate(words):
        for a, b in ((3, 2), (5, 3), (7, 4)):
            cells += chron(word, a, b, i % 3 - 1)
    # xi^2=2^alpha 3^nu zeta for zeta of order 4, 6 and 12 respectively.
    tests = [(4, 1, 0, [(1, 0, 0), (1, 0, 1)]),
             (6, 0, 1, [(1, 0, 0), (1, 0, 1)]),
             (12, 1, 1, times([(1, 0, 0), (1, 0, 3)],
                              [(1, 0, 0), (1, 0, -2)]))]
    signs = [0, 0]
    for d, alpha, nu, xi in tests:
        pairs = [(e, q) for q in range(1, 10) for e in range(2, 20)
                 if e % 2 == alpha and q % 2 == nu and gcd(q, e) == 1 and
                 2 ** e > 3 ** q]
        for j, (e, q) in enumerate(pairs):
            for a, b in pairs:
                if (a, b) != (e, q):
                    signs[split(d, alpha, nu, xi, q, e, a, b, j % 3 - 1)] += 1
    denoms = 0
    for q, e in ((3, 5), (5, 9), (7, 12)):
        for g, m, r, s in product((1, 2, 3, 4), (-1, 0, 2), (1, 2), (0, 2)):
            determinant_denominator(q, e, g, m, r, s)
            denoms += 1
    print("words, coefficient checks, split negative k, split positive k, denominator checks")
    print(len(words), cells, *signs, denoms)


if __name__ == "__main__":
    main()
