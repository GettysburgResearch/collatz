"""Exact finite checks for EXIT.md. Run with Python 3.10 or later."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product


def step(x):
    return (3*x + 1)//2 if x % 2 else x//2


def graph(Y):
    """Component sizes, identified by least member."""
    parent = list(range(Y))

    def root(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x

    for x in range(1, Y):
        y = step(x)
        if y < Y:
            a, b = sorted((root(x), root(y)))
            parent[b] = a
    return Counter(root(x) for x in range(1, Y))


def check(Y):
    """Check the outcome classes, one-sided edge geometry, record split."""
    groups = defaultdict(list)
    for x in range(1, Y):
        path = []
        y = x
        while y < Y and y not in path:
            path.append(y)
            y = step(y)
        if y < Y:
            y = min(path[path.index(y):])
            path = path[:path.index(y)]
        else:
            assert y % 3 == 2 and path[-1] == (2*y-1)//3
        groups[y].append(x)
        d = [0]
        for a in path:
            d.append(d[-1] + (22 if a % 2 == 0 else -13))
        t = d.index(max(d))
        assert all(v < d[t] for v in d[:t])
        assert all(v <= d[t] for v in d[t+1:])
        if y >= Y:
            assert t < len(path)
    assert graph(Y) == {min(V): len(V) for V in groups.values()}


def benchmark(n):
    """Unique maximum split, exact R_n with denominator 6**n."""
    powers = [3**i for i in range(n+1)]
    pos, neg = [1], [1]
    a, b = [1], [1]
    q0 = 1
    for i in range(1, n+1):
        while powers[q0] < (1 << i):
            q0 += 1
        pos = [0]*q0 + [pos[q-1]+pos[q] for q in range(q0, i)] + [pos[-1]]
        neg = [1] + [neg[q-1]+neg[q] for q in range(1, q0)] + [0]*(i+1-q0)
        v = pos[q0]
        for q in range(q0+1, i+1):
            v = v*3 + pos[q]
        a.append(v)
        b.append(sum(neg))
    num = sum((a[i]*b[n-i]*powers[n-i]) << i for i in range(n+1))
    return Fraction(num, 6**n)


def brute(n):
    s = Fraction()
    for bits in product((0, 1), repeat=n):
        num, den = 1, 1
        v = Fraction(1)
        for bit in bits:
            num *= 2
            den *= 3**bit
            v = min(v, Fraction(num, den))
        s += v
    return s/(1 << n)


def main():
    for n in range(12):
        assert benchmark(n) == brute(n)
    n = 1600
    upper = benchmark(n)
    rho = Fraction(966, 1000)
    lower = upper - rho**(n+1)/(1-rho)
    scale = 10**20
    a, b = int(scale*lower), int(scale*upper)
    assert a == b
    print(f'0.{a:020d} < R < 0.{a+1:020d}')
    for Y in range(3, 257):
        check(Y)
    print('Y   size of component of 1   largest other size   its minimum')
    for n in (10, 15, 20):
        Y = 1 << n
        C = graph(Y)
        m1 = C.pop(1)
        m2, u = max((size, -u) for u, size in C.items())
        print(Y, m1, m2, -u)


if __name__ == '__main__':
    main()
