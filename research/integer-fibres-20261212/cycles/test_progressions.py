"""Exact finite checks for the local correlation argument."""
from fractions import Fraction as F
from itertools import product
from math import prod
from random import Random


def check(condition):
    if not condition:
        raise AssertionError


def predictions():
    count = 0
    for n in range(1, 10):
        for x in product(range(2), repeat=n):
            def key(i, h):
                return tuple(x[j % n] for j in range(i-h, i))

            def predictor(h):
                totals = {}
                for i in range(n):
                    group = totals.setdefault(key(i, h), [0, 0])
                    group[0] += x[i]
                    group[1] += 1
                return [F(*totals[key(i, h)]) for i in range(n)]

            for a, b in [(1, 2), (2, 5), (3, 7)]:
                p = predictor(a)
                q = predictor(b)
                weight = [(-1)**sum(key(i, b)) for i in range(n)]
                original = sum((x[i]-p[i])*weight[i] for i in range(n))
                replaced = sum((q[i]-p[i])*weight[i] for i in range(n))
                check(original == replaced)
                count += 1
    print("conditional means", count)


def cubes():
    count = 0
    for m in range(1, 5):
        for h in range(m):
            coeff = [1]+[h-j for j in range(m) if j != h]
            for pairs in product([(i, j) for i, j in product(range(3), repeat=2)
                                  if i != j], repeat=m):
                values = [sum(c*t for c, t in zip(coeff, choice))
                          for choice in product(*pairs)]
                check(values.count(max(values)) == 1)
                check(max(values)-min(values) <= 3*m*m)
                count += 1
    print("unique latest translates", count)


def cauchy():
    random = Random(101)
    count = 0
    for m in range(1, 5):
        for h in range(m):
            for _ in range(8):
                n = random.randrange(3, 18)
                f = [tuple(random.randrange(-1, 2) for _ in range(n))
                     for j in range(m)]
                coeff = [1]+[h-j for j in range(m) if j != h]
                # Full cyclic lag average. Include the arbitrary lag weight
                # chosen to match the sign of each individual correlation.
                lhs = F(sum(abs(sum(prod(f[j][(i+(j-h)*l) % n]
                                         for j in range(m)) for i in range(n)))
                            for l in range(n)), n*n)
                # Averaging translations in {0,1}. The reduced cube average
                # here has no interval loss by periodicity.
                total = 0
                for pairs in product(list(product(range(2), repeat=2)), repeat=m):
                    shifts = [sum(c*t for c, t in zip(coeff, choice))
                              for choice in product(*pairs)]
                    total += sum(prod(f[h][(i+s) % n] for s in shifts)
                                 for i in range(n))
                check(lhs**(2**m) <= F(total, n*4**m))
                count += 1
    print("cyclic elimination inequalities", count)


if __name__ == "__main__":
    predictions()
    cubes()
    cauchy()
