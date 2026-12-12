"""Exact rational certificates for PairCoupling.md. Python 3.9+."""

from fractions import Fraction as F
from math import isqrt
from itertools import permutations


def require(ok):
    if not ok:
        raise ValueError("rational inequality failed")


def log_window(x):
    """Natural logarithm on 1 <= x <= 2 by atanh with a geometric tail."""
    require(1 <= x <= 2)
    y = (x - 1) / (x + 1)
    require(0 <= y <= F(1, 3))
    m = 13
    lo = 2 * sum(y**(2*j+1) / (2*j+1) for j in range(m))
    return lo, lo + 2 * y**(2*m+1) / ((2*m+1)*(1-y*y))


def logs(x):
    """Outward bounds for log base two."""
    x = F(x)
    require(x > 0)
    v = 0
    while x < 1:
        x *= 2
        v -= 1
    while x >= 2:
        x /= 2
        v += 1
    lo, hi = log_window(x)
    a, b = log_window(F(2))
    den = 10**10
    l = (lo / b * den).__floor__()
    r = (hi / a * den).__ceil__()
    return v + F(l, den), v + F(r, den)


def entropy(q):
    require(sum(q) == 1 and min(q) > 0)
    return (-sum(u*logs(u)[1] for u in q),
            -sum(u*logs(u)[0] for u in q))


def ordered(pair):
    """Symmetrize an exact ordered probability table."""
    table = {}
    for a, b, p in pair:
        for x, y in ((a, b), (b, a)):
            table[x, y] = table.get((x, y), 0) + p/2
    return table


def distribution(a, b=None):
    if b is None:
        return [
            ordered([(0, 0, F(24, 25)), (a, -a, F(1, 25))]),
            ordered([(0, a, F(1))]),
        ], [-a, 0, a], [F(16, 1000), F(1), F(393, 1000)]
    return [
        ordered([(0, 0, F(249, 250)), (a-b, b-a, F(1, 250))]),
        ordered([(0, a, F(19, 20)), (a-b, b, F(1, 20))]),
        ordered([(0, b, F(19, 20)), (b-a, a, F(1, 20))]),
    ], [0, a, b, a-b, b-a], [F(1), F(1, 3), F(1, 3), F(28, 1000), F(28, 1000)]


def convolution(x, y):
    m = len(x)
    return [sum(x[j]*y[(i-j) % m] for j in range(m)) for i in range(m)]


def upper_quarter_power(x):
    den = 10**12
    y = F(isqrt(isqrt((x*den**4).__floor__()))+1, den)
    require(y**4 >= x)
    return y


def costs(a, b=None):
    tables, support, weights = distribution(a, b)
    labels = [0, a] if b is None else [0, a, b]
    m = 3 if b is None else 9
    require(len(set(x % m for x in support)) == len(support))
    q = [F(0)]*len(support)
    t = 0
    for d, table in zip(labels, tables):
        t += entropy(list(table.values()))[0] / len(tables)
        for (x, y), p in table.items():
            require(x+y == d and p == table[y, x])
            q[support.index(x)] += p/len(tables)
    if b is None:
        require(q == [F(1, 100), F(73, 100), F(26, 100)])
    else:
        require(q == [F(973, 1500), F(1, 6), F(1, 6), F(9, 1000), F(9, 1000)])
    h = entropy(q)[1]
    u = [F(0)]*m
    for i, x in enumerate(support):
        u[x % m] = weights[i]
    pair = convolution(u, [u[-j] for j in range(m)])
    omega = convolution(pair, pair)
    require(all(omega[-i] == omega[i] for i in range(m)))
    v = [x*x*upper_quarter_power(x) for x in omega]
    moment = sum(x*x for x in convolution(v, v))
    cost = logs(moment)[1]/3 - 12*sum(
        r*logs(z)[0] for r, z in zip(q, weights)) - 6*t
    return 3*(h-t), 3*(2*h-t), cost


def main():
    g, G = logs(3)
    # Both coefficients are bounded from above, and the costs are positive.
    l1 = (2*G-3)/G
    l2 = (2-g)/g
    c1 = [costs(1), costs(-1)]
    c2 = [costs(a-c, b-c) for c, a, b in permutations([0, 2, 5])]
    bounds = [F(491, 1000), F(1873, 1000), F(1992, 1000)]
    for j, bound in enumerate(bounds):
        require(min(t[j] for t in c1+c2) > 0)
        total = l1*max(t[j] for t in c1) + l2*max(t[j] for t in c2)
        require(total < bound)
        print(("short mean", "mass", "short second moment")[j],
              "<", F((10**8*total).__ceil__(), 10**8), "<=", bound)
    print("checked 2 oriented singles and 6 oriented triangles")


if __name__ == "__main__":
    main()
