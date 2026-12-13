"""Exact controls for ROWS, SECOND, FREE and the slicing in GOWERS.

These finite identities and decompositions do not measure an asymptotic
rate or decide any of the density tests in the notes.
"""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import comb, gcd

from check_clocks import T, at, require


@lru_cache(None)
def path(x, n):
    states = [x]
    for _ in range(n):
        states.append(T(states[-1]))
    return tuple(states)


def simple(x, n):
    a = path(x, n)
    return len(set(a)) == n+1


def first_at(y, n):
    return y[-1] if len(y) == n+1 and y[-1] not in y[:-1] else None


def visit_rows():
    # All first-visit labels at once, including the periodic correction.
    trials = 0
    for X, n in product((2, 3, 10, 31, 82), range(9)):
        expected = Counter()
        for x in range(1, X+1):
            y = first_at(path(x, n), n)
            require((y is not None) == simple(x, n))
            if y:
                expected[y] += F(1, X)
        actual = Counter()
        for k in range(n+1):
            for q in range(k+1):
                Y = F(X*3**q, 2**k)
                weight = F(comb(k, q), 2**k)/Y
                for z in range(1, int(Y)+1):
                    if k == n:
                        actual[z] += weight
                    elif first_at(path(T(z), n-k-1), n-k-1) == z:
                        actual[z] -= weight
                if k == n:
                    continue
                for z in range(1, int((3*Y+1)/2)+1):
                    y = first_at(path(z, n-k-1), n-k-1)
                    if y is None:
                        continue
                    actual[y] += weight*(3*(z % 3 == 2)-(2*z <= 3*Y))/3
        for z in set(actual) | set(expected):
            require(actual[z] == expected[z])
            trials += 1
    return trials


def independent_endpoints():
    X = 10
    trials = 0
    for r in (2, 3):
        for ns in product((0, 1, 3, 5, 8), repeat=r):
            rows = [Counter(first_at(path(x, n), n) for x in range(1, X+1))
                    for n in ns]
            term = 0
            for y in rows[0]:
                if y:
                    p = 1
                    for row in rows:
                        p *= row[y]
                    term += p
            direct = 0
            for xs in product(range(1, X+1), repeat=r):
                if all(simple(x, n) for x, n in zip(xs, ns)):
                    direct += len(set(path(x, n)[-1]
                                      for x, n in zip(xs, ns))) == 1
            require(term == direct)
            trials += 1
    return trials


def root(x):
    if x <= 2:
        return 1
    a = T(x)
    return a if a > 2 else 1


def collapsed(x):
    a = [x if x > 2 else 1]
    while a[-1] > 1:
        a.append(root(a[-1]))
        require(len(a) < 1000)
    return a


def joins():
    trials = 0
    for x in range(1, 257):
        for y in (5*x, 257-x):
            a, b = collapsed(x), collapsed(y)
            common = set(a) & set(b)
            w = next(z for z in a if z in common)
            require(w == next(z for z in b if z in common))
            # Predecessor subtraction isolates the first common vertex.
            other = {root(z) for z in common if z > 1}
            require(common-other == {w})
            for n, m in product((0, len(a)//2, len(a)-1, len(a)+1),
                                (1, len(b)//2, len(b)-1, len(b)+3)):
                actual = at(x, n)[0]
                observed = actual >= 3 and actual in path(y, m)
                by_clock = (a.index(w) <= n < len(a)-1
                            and b.index(w)+n-a.index(w) <= m)
                require(observed == by_clock)
                trials += 1
    return trials


def slices():
    trials = 0
    for k in range(1, 5):
        vertices = list(product((0, 1), repeat=k))
        primes = (17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61,
                  67, 71, 73, 79)
        # Fix v_j=2^(j-1) for j>0 and do CRT on v_0.
        v = [2**j for j in range(k)]
        v0 = 0
        mod = 1
        for a, p in zip(vertices, primes):
            t = sum(b*c for b, c in zip(a, v))
            v0 += mod*((-t-v0)*pow(mod, -1, p) % p)
            mod *= p
        slopes = [v0+sum(b*c for b, c in zip(a, v)) for a in vertices]
        require(min(slopes) > 0 and gcd(v0, *v) == 1)
        for i, s in enumerate(slopes):
            for j, t in enumerate(slopes):
                require((t % primes[i] == 0) == (i == j))
                trials += 1
    return trials


if __name__ == "__main__":
    print("Expanded first visits", visit_rows(), "independent rows",
          independent_endpoints(), "join tests", joins(), "CRT slices",
          slices())
