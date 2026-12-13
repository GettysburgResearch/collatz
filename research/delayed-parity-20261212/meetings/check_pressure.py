"""Small exact checks for PRESSURE and the translation identities of RETIMED."""

from collections import Counter
from fractions import Fraction as F
from itertools import product

from check_budget import require


def target(x, g):
    return (3*x+1)/2**g


def reverse(y):
    x, j = y, 0
    while x % 2 == 0:
        x //= 2
        j += 1
    return x, j


def histories():
    checks = 0
    for h in range(1, 5):
        m = 3**h
        seen = {}
        for gaps in product(range(1, 6), repeat=h):
            A = F(m, 2**sum(gaps))
            E = F(0)
            for g in reversed(gaps):
                E = target(E, g)
            r = E.numerator*pow(E.denominator, -1, m) % m
            y = r+m*100001
            y += m*(1-y % 2)
            x = y
            for g in gaps:
                require(((x << g)-1) % 3 == 0)
                x = ((x << g)-1)//3
                require(x % 2 == 1)
            require(A*x+E == y)
            label = sum(gaps), r
            starts = seen.setdefault(label, set())
            require(x not in starts)
            starts.add(x)
            for g in reversed(gaps):
                x, k = reverse(3*x+1)
                require(k == g)
            require(x == y)
            checks += 1
    return checks


def potentials():
    checks = 0
    for m in range(2, 6):
        M = 3**m
        lam = [F((7*r+13) % 31, 8) if r % 3 else F(0)
               for r in range(M//3)]

        def value(y):
            return lam[y % (M//3)]

        P = [F(0)]*M
        for r in range(M):
            for g in range(1, 25):
                t = (2**g*r-1)
                if t % 3 == 0:
                    P[r] = max(P[r], value(t//3)*F(3, 2**g))
        for x in range(1, M, 2):
            if x % 3 == 0:
                continue
            v = x
            main = cost = 0
            slope = F(1)
            for _ in range(6):
                v, g = reverse(3*v+1)
                require(g <= 24)
                slope *= F(3, 2**g)
                main += 1/slope
                cost += max(0, 1-value(v)+P[v % M])/slope
            require(cost >= main+value(x)-value(v)/slope)
            checks += 1
    return checks


def erased():
    # A smaller forward closure tests the exact decompositions,
    # independently of the universal high and low bounds.
    closed = {1}
    for x in range(1, 80, 2):
        while x not in closed:
            closed.add(x)
            x, _ = reverse(3*x+1)
    rows, joined = Counter(), Counter()
    for start in range(1, 600, 2):
        x, k, old, new = start, 0, F(1), F(1)
        while True:
            if x in closed:
                if old == new:
                    v, j, ratio = x, k, F(1)
                    while True:
                        joined[v, j, old*ratio, old] += F(1, start)
                        if v == 1:
                            break
                        ratio *= F(3*v+1, 3*v)
                        v, _ = reverse(3*v+1)
                        j += 1
                rows[x, k, old, new] += F(1, start)
            if x == 1:
                break
            factor = F(3*x+1, 3*x)
            old *= factor
            if x not in closed:
                new *= factor
            x, _ = reverse(3*x+1)
            k += 1
    require(rows == joined)
    return len(rows)


if __name__ == "__main__":
    print("Inverse words", histories(), "transfer inequalities", potentials(),
          "first-entrance rows", erased())
