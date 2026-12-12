"""Exact finite checks for the all-column entropy argument."""
from fractions import Fraction as F
from itertools import product
from random import Random


def check(condition):
    if not condition:
        raise AssertionError


def valuation(x):
    if x == 0:
        raise ValueError("zero coefficient")
    a = 0
    while x % 3 == 0:
        a += 1
        x //= 3
    return a


def decaying_recurrence():
    # Use 1/G with G(0)=1, so there can be no common factor.
    count = 0
    for degree in range(1, 4):
        for g in product((-27, -9, -3, 3, 9, 27), repeat=degree):
            r = min(F(valuation(x), i+1) for i, x in enumerate(g))
            n, d = r.numerator, r.denominator
            a = (0,)*(degree-1) + (1,)
            seen = {}
            for j in range(1, 9**degree*d+2):
                key = (j % d,) + a
                if key in seen:
                    start = seen[key]
                    period = j-start
                    check(period % d == 0)
                    check(any(t >= start and y[-1] % 3
                              for y, t in seen.items()))
                    break
                seen[key] = j
                total = 0
                for i, x in enumerate(g, start=1):
                    power = (n*j)//d - (n*(j-i))//d
                    check(x % 3**power == 0)
                    total -= x//3**power * a[-i]
                a = a[1:] + (total % 9,)
            else:
                raise AssertionError
            count += 1
    print("rational generating series", count)


def antiderivatives():
    # Compute the period of the whole companion matrix mod 3.
    random = Random(4041)
    count = 0
    for degree in range(1, 7):
        for _ in range(40):
            coefficients = [random.randrange(3**5) for _ in range(degree)]
            coefficients[-1] = 1 + 3*random.randrange(81)
            identity = [[int(i == j) for j in range(degree)]
                        for i in range(degree)]

            def apply(vector):
                return [sum(c*x for c, x in zip(coefficients, vector))
                        % 3**5] + vector[:-1]

            images = [apply(x) for x in identity]
            period = 1
            while any(x % 3 != y for a, b in zip(images, identity)
                      for x, y in zip(a, b)):
                images = [apply(x) for x in images]
                period += 1
                check(period < 100000)
            v = [random.randrange(3**5) for _ in range(degree)]
            v[0] = 1 + 3*random.randrange(81)
            D = [random.randrange(3**5)]
            for _ in range(64):
                D.append((D[-1]+v[0]) % 3**5)
                v = [sum(x*a[j] for x, a in zip(v, images)) % 3**5
                     for j in range(degree)]
            for h in range(3):
                values = [D[j*3**h] for j in range(8)]
                check(len({x % 3**h for x in values}) == 1)
                check(len({x % 3**(h+2) for x in values}) == 8)
                count += 1
    print("eight-point antiderivative tests", count)


def last_weight():
    tested = 0
    vectors = list(product([-9, -3, 1, 3], repeat=3))
    for f, g in product(vectors, repeat=2):
        product_fg = [sum(f[i]*g[k-i] for i in range(3) if 0 <= k-i < 3)
                      for k in range(5)]
        for n, d in [(0, 1), (1, 3), (1, 2), (2, 3), (1, 1)]:
            def last(coeffs):
                return -min((d*valuation(x)-n*i, -i)
                            for i, x in enumerate(coeffs) if x)[1]
            check(last(product_fg) == last(f)+last(g))
            tested += 1
    print("last-index products", tested)


def triangle():
    count = 0
    options = [(0, 0), (0, 1), (1, 1)]
    for (a, b), (c, d) in product(options, repeat=2):
        for i, j in product([0, 1], repeat=2):
            check((3*i*(a-c) + 2*j*(b-d)) % 9 not in (1, 8))
            count += 1
    print("triangle deletions", count)


if __name__ == "__main__":
    triangle()
    last_weight()
    antiderivatives()
    decaying_recurrence()
