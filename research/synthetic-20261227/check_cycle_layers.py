"""Exact finite checks for CycleLayers.md. Run with Python 3.10 or newer."""

from functools import lru_cache
from itertools import accumulate, product
from math import gcd, lcm, prod
from random import Random


def check(condition, context):
    if not condition:
        raise AssertionError(context)


def divisors(n):
    return [d for d in range(1, n + 1) if n % d == 0]


def reduce_poly(a, b):
    """Division in Z[Z] by a monic polynomial. Coefficients start at degree zero."""
    a = list(a)
    n = len(b) - 1
    q = [0] * max(0, len(a) - n)
    for i in reversed(range(len(q))):
        q[i] = a[n + i]
        for j, x in enumerate(b):
            a[i + j] -= q[i] * x
    return tuple(q), tuple((a + [0] * n)[:n])


@lru_cache(None)
def phi(d):
    poly = (-1,) + (0,) * (d - 1) + (1,)
    for k in divisors(d)[:-1]:
        poly, rem = reduce_poly(poly, phi(k))
        check(not any(rem), ("division", d, k))
    return poly


def determinant(matrix):
    """Fraction-free elimination."""
    a = [list(row) for row in matrix]
    n = len(a)
    last, sign = 1, 1
    for i in range(n - 1):
        k = next((j for j in range(i, n) if a[j][i]), None)
        if k is None:
            return 0
        if i != k:
            a[i], a[k] = a[k], a[i]
            sign *= -1
        pivot = a[i][i]
        for j in range(i + 1, n):
            for h in range(i + 1, n):
                value = a[j][h] * pivot - a[i][h] * a[j][i]
                a[j][h], r = divmod(value, last)
                check(r == 0, ("Bareiss", i, j, h))
        last = pivot
    return sign * a[-1][-1]


def bezout(q, e):
    w = pow(e, -1, q)
    v = (1 - w * e) // q
    return v, w


@lru_cache(None)
def power(Zpoly, d, h):
    return reduce_poly([0] * (h % d) + [1], Zpoly)[1]


def normal_form(terms, poly, d, q, w):
    """Reduce a sum of (integer, U exponent, Z exponent) in the integral ring."""
    f = len(poly) - 1
    out = [0] * (q * f)
    for coeff, i, j in terms:
        wrap, t = divmod(i, q)
        for h, val in enumerate(power(poly, d, j - wrap * w)):
            out[t * f + h] += coeff * (1 << wrap) * val
    return out


@lru_cache(None)
def matrix_index(poly, d, q, e, v, w):
    columns = []
    for i in range(q):
        for j in range(len(poly) - 1):
            columns.append(normal_form([(1, i + e, j), (-3, i, j + v)],
                                       poly, d, q, w))
    return abs(determinant(columns))


def evaluate(terms, u, z, D):
    return sum(a * pow(u, i, D) * pow(z, j, D) for a, i, j in terms) % D


def layer_modulus(d, q, e):
    poly = phi(d)
    n = len(poly) - 1
    return sum(a * (1 << (e * j)) * 3 ** (q * (n - j))
               for j, a in enumerate(poly))


def aux_binomial(a, b, q, e, v, w):
    k = a * q + b * e
    return [(2 ** max(0, -a) * 3 ** max(0, -b), max(0, k), 0),
            (-2 ** max(0, a) * 3 ** max(0, b), max(0, -k), -w * a + v * b)]


def inspect(word, change):
    p, A = len(word), sum(word)
    g = gcd(p, A)
    q, e = p // g, A // g
    v, w = bezout(q, e)
    v, w = v + e * change, w - q * change
    S = list(accumulate(word, initial=0))[:-1]
    k = [t - i * e // q for i, t in enumerate(S)]
    N = sum(2 ** t * 3 ** (p - 1 - i) for i, t in enumerate(S))
    D = 2 ** A - 3 ** p
    check(D > 0, word)
    c = D // gcd(D, N)

    # The rational trajectory and its common reduced denominator.
    x = N
    for a in word:
        check(x % 2 == 1 and D // gcd(D, x) == c, ("trajectory", word))
        x, r = divmod(3 * x + D, 2 ** a)
        check(r == 0, ("step", word))
    check(x == N, ("return", word))

    terms = [(2 ** (k[i] - min(k)), q - 1 - (i * e % q),
              v * i + w * (i * e // q)) for i in range(p)]
    z = (2 ** e * pow(3, -q, D)) % D
    u = (pow(2, v, D) * pow(3, w, D)) % D
    check(pow(z, g, D) == 1 % D and
          pow(u, q, D) == (2 * pow(z, -w, D)) % D and
          pow(u, e, D) == (3 * pow(z, v, D)) % D, ("relations", word))
    value = evaluate(terms, u, z, D)
    multiplier = pow(2, -min(k), D) * pow(u, q - 1, D) * pow(3, 1 - p, D)
    check((value - multiplier * N) % D == 0, ("evaluation", word))
    whole = (-1,) + (0,) * (g - 1) + (1,)
    check(matrix_index(whole, g, q, e, v, w) == D, ("global index", word))
    for a, b in ((1, 0), (0, 1), (-2, 1), (-3, 2), (8, -5)):
        Q = aux_binomial(a, b, q, e, v, w)
        check(evaluate(Q, u, z, D) == 0, ("auxiliary", word, a, b))

    layers, classes, active, filters = [], [], [], 0
    for d in divisors(g):
        poly = phi(d)
        Dd = layer_modulus(d, q, e)
        check(matrix_index(poly, d, q, e, v, w) == Dd, ("layer index", word, d))
        check(sum(a * z ** j for j, a in enumerate(poly)) % Dd == 0,
              ("cyclotomic", word, d))
        cd = Dd // gcd(Dd, N)
        check(Dd // gcd(Dd, value) == cd, ("class order", word, d))
        layers.append(Dd)
        classes.append(cd)
        coeff = normal_form(terms, poly, d, q, w)
        if any(coeff):
            active.append(d)
            # Test low-degree filters, including nonconstant cyclotomic coefficients.
            for m in range(1, (q + 1) // 2):
                for a, j in ((1, 0), (-1, 1), (2, -1)):
                    filtered = terms + [(a * b, h + m, t + j) for b, h, t in terms]
                    vec = normal_form(filtered, poly, d, q, w)
                    check(any(vec), ("annihilator", word, d, m))
                    out = [(b, h // (len(poly) - 1), h % (len(poly) - 1))
                           for h, b in enumerate(vec)]
                    check(cd * evaluate(out, u, z, Dd) % Dd == 0,
                          ("filter class", word, d, m))
                    filters += 1
    primitive = all(word != word[j:] + word[:j] for j in range(1, p))
    check(not primitive or lcm(*active) == g, ("active", word))
    check(prod(layers) == D, ("factorization", word))
    rho = D // lcm(*layers)
    check(rho == gcd(g, D ** g), ("overlap", word))
    check(c % lcm(*classes) == 0 and (rho * lcm(*classes)) % c == 0,
          ("denominator", word))
    return c, layers, classes, filters, primitive


def main():
    check(inspect((3,) * 5, 0)[:3] == (5, [5, 6505], [1, 1]), "gluing")
    example = inspect((1, 1, 1, 2, 1, 4), -1)
    check(example[:3] == (59, [5, 59], [1, 59]) and example[-1], "average")
    # q=2 and d=4. Over Q(i), U²−2i has the root 1+i.
    # In Z[Z,U]/(Z²+1,U²−2Z), (U−(1+Z))(U+(1+Z)) vanishes.
    factors = [[(1, 1, 0), (s, 0, 0), (s, 0, 1)] for s in (1, -1)]
    cross = [(a * b, i + k, j + h) for a, i, j in factors[0]
             for b, k, h in factors[1]]
    check(all(any(normal_form(f, phi(4), 4, 2, -1)) for f in factors)
          and not any(normal_form(cross, phi(4), 4, 2, -1)), "quadratic exception")
    words = [w for n in range(1, 7) for w in product(range(1, 5), repeat=n)
             if 2 ** sum(w) > 3 ** n]
    rng = Random(831)
    for n in range(7, 17):
        for _ in range(60):
            w = tuple(rng.randrange(1, 6) for _ in range(n))
            if 2 ** sum(w) > 3 ** n:
                words.append(w)
    words.extend([(1, 4) * 4, (2,) * 12, (3,) * 5, (1, 2, 2, 3, 1, 3) * 2])
    counts = [0] * 5
    for index, w in enumerate(words):
        c, layers, classes, filters, primitive = inspect(w, index % 3 - 1)
        for j, value in enumerate([primitive, len(layers), filters,
                                   c != classes[0], c != lcm(*classes)]):
            counts[j] += value
    print("words, primitive, layers, filters, average misses, separate-order misses")
    print(len(words), *counts)


if __name__ == "__main__":
    main()
