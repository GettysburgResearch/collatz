"""Finite checks for the reduction in ProjectedTags.md. Python >= 3.9."""
from itertools import product
from math import gcd
from random import Random


def multiply(a, b):
    answer = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            answer[i+j] += x*y
    return answer


def resonant(poly, H, p):
    """Reduce modulo X^q - 2^a."""
    g = gcd(H, p)
    q, a = p//g, H//g
    remainder = [0]*q
    for j, x in enumerate(poly):
        remainder[j % q] += x << (a*(j//q))
    return not any(remainder)


def project(poly, x, k):
    return sum(c*x[k+j] for j, c in enumerate(poly))


def cyclic():
    """One complete period suffices for the exact slope case."""
    count = zeros = 0
    polynomials = [
        [1], [-1, 1], [-2, 1], [1, -2, 1], [-2, 0, 1],
        [-2, 0, 0, 1], [-4, 0, 0, 1], [1, 2, -1, -1],
        multiply([-2, 0, 1], [-1, 1]),
    ]
    for p in range(1, 8):
        for H in range(p):
            q = p // gcd(H, p)
            for poly in polynomials:
                vanishes = resonant(poly, H, p)
                for x in product((-1, 0, 1), repeat=p):
                    z = [x[(j*H) % p] << (j*H//p) for j in range(q+len(poly)-1)]
                    zero = all(project(poly, z, i) == 0 for i in range(q))
                    assert zero == (vanishes or not any(z[:q]))
                    count += 1
                    zeros += int(zero)
    return count, zeros


def residual():
    """Dyadic recurrences at perturbed slopes, with short common periods."""
    rng = Random(823414)
    M, t, w = 60, 25, 4
    n = M*t
    assert t > 4*(w+1)
    count = 0
    for m in range(1, 6):
        for b in range(m+1):
            for _ in range(16):
                seed = [rng.choice((-3, -2, -1, 1, 2, 3)) << (1+j*b//m)
                        for j in range(m)]
                base = [-(1 << b)] + [0]*(m-1) + [1]
                poly = multiply(base, [1, rng.randint(-5, 5), -2])
                for sign in (-1, 1):
                    p = 100*n*m
                    H = b*(p//m)+sign*rng.randint(1, 8)
                    if not 0 <= H < p:
                        continue
                    z = [seed[j % m] << (b*(j//m)) for j in range(n+len(poly)-1)]
                    for j, x in enumerate(z):
                        scale = 1 << (j*H//p)
                        assert x % scale == 0 and abs(x//scale) <= 1 << w
                    assert all(project(poly, z, i) == 0 for i in range(n))
                    A = (2*M*H+p)//(2*p)
                    assert 0 < 4*abs(M*H-A*p) < p
                    assert all(z[j+M] == z[j] << A for j in range(len(z)-M))
                    count += 1
    return count


if __name__ == "__main__":
    print("exact-slope inputs and zero projections:", cyclic())
    print("perturbed-slope recurrences:", residual())
