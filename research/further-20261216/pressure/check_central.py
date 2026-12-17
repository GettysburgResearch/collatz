"""Check the shifted transfer on finite grids using enumerated words."""
from cmath import exp, pi
from itertools import product
from math import comb
from check_landings import numerators


def table(n):
    return [list(numerators(n, k)) for k in range(n+1)]


def char(x):
    return exp(2j*pi*(x % 1))


def transform(rows, n, k, y):
    if not 0 <= k <= n:
        return 0
    return sum(char(-d*y/(1 << n)) for d in rows[k]) / (1 << n)


def check(m, t, r, z):
    n = m+t+r
    row_m, row_t, row_r, row_n = map(table, [m, t, r, n])
    high = 0
    entries = 0
    for k in range(n+1):
        for a in range(1 << (t+r)):
            phases = [3**(k-s)*(a+z)/(1 << r) for s in range(k+1)]
            mat = [[transform(row_t, t, s-l, phases[s]) for l in range(s+1)]
                   for s in range(k+1)]
            observed = [0.]*(k+1)
            for u in range(1 << m):
                y = a+z+(u << (t+r))
                amp = 0j
                for s, row in enumerate(mat):
                    val = sum(coeff*transform(row_m, m, l, 3**(k-l)*y/(1 << (t+r)))
                              for l, coeff in enumerate(row))
                    observed[s] += abs(val)**2
                    amp += val*transform(row_r, r, k-s, a+z)
                exact = transform(row_n, n, k, y)
                assert abs(amp-exact) < 1e-9
                entries += 1
            for s, row in enumerate(mat):
                expect = sum(abs(coeff)**2*comb(m, l)/(1 << m)
                             for l, coeff in enumerate(row))
                assert abs(observed[s]-expect) < 1e-9
                high += 1
    return entries, high


if __name__ == "__main__":
    count = [0, 0]
    for m, t, r, z in product([1, 3], [1, 3], [0, 2], [0, .25, .37]):
        a, b = check(m, t, r, z)
        count[0] += a
        count[1] += b
    print(count[0], "shifted fixed-count transforms and", count[1], "lift sums")
