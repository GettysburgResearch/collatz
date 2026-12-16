"""Finite checks for LAYERS.md. Run with Python 3, without -O."""
from fractions import Fraction
from itertools import combinations, permutations
from math import gcd, log, prod


def order(n, p):
    n = abs(n)
    assert n
    if p == 2:
        return (n & -n).bit_length()-1
    v = 0
    while n % p == 0:
        n //= p
        v += 1
    return v


def local(z, p):
    return order(z.numerator, p) - order(z.denominator, p)


def walk(start, n):
    x, s = [start], [0]
    for i in range(n):
        t = 3*x[-1]+1
        e = order(t, 2)
        x.append(t >> e)
        s.append(s[-1]+e)
    return x, s


def test(x, s, dates, p):
    r = len(dates)-1
    a = [i-dates[0] for i in dates]
    t = [s[i]-s[dates[0]] for i in dates]
    z = [Fraction(x[i] << d, 3**h) for i, d, h in zip(dates, t, a)]
    w = [order(x[i], p) for i in dates]
    u = [b-c for b, c in zip(z[1:], z)]
    numerators = []
    for j, q in enumerate(u):
        b = q * 3**a[j+1] / 2**t[j]
        assert b.denominator == 1 and gcd(b.numerator, 6) == 1
        assert 0 < b < 3**(t[j+1]-t[j])
        assert order(b.numerator, p) >= min(w[j:j+2])
        assert local(q, 2) == t[j] and local(q, 3) == -a[j+1]
        numerators.append(b.numerator)
    m = w.index(max(w))
    for j in range(r+1):
        if j != m:
            value = sum(u[min(m,j):max(m,j)])
            assert value == abs(z[j]-z[m])
            assert local(value, p) >= w[j]
    cleared = [int(q*3**a[-1]) for q in u]
    height = max(cleared)//gcd(*cleared)
    assert 2**t[-2] <= height <= sum(cleared) < 3**t[-1]
    assert prod(numerators) < 3**t[-1]
    # Use a deliberately relaxed target to test the exponent-array rounding.
    b = [[-local(q,v)*log(v) for q in u] for v in (2, 3, p)]
    local_norms = list(map(max, b))
    b[-1] = [-v*log(p) for j,v in enumerate(w) if j != m]
    b.append([log(float(q)) for q in u])
    local_norms.append(max(b[-1]))
    cost = t[-1]
    exps = [min(value-norm, 0) for row,norm in zip(b,local_norms) for value in row]
    total = sum(int(-16*r*c/cost) for c in exps)
    assert sum(exps) <= (log(prod(numerators))-(sum(w)-max(w))*log(p)
                         -r*log(height)+1e-8)
    assert total*cost/(16*r) >= -sum(exps)-cost/4-1e-8
    return (r, t[-2])


def determinant(r):
    for offset in range(5):
        rows = [[(2**((j+1)*16**i)) * (2*i+2*j+1+2*offset)
                 for j in range(r)] for i in range(r)]
        terms = [prod(row[j] for row,j in zip(rows, perm))
                 for perm in permutations(range(r))]
        orders = [order(t, 2) for t in terms]
        assert orders.count(min(orders)) == 1


if __name__ == "__main__":
    count = 0
    for start in range(3, 800, 2):
        x, s = walk(start, 90)
        for p in (5, 7, 11, 17):
            dates = [i for i, y in enumerate(x) if y%p == 0]
            if len(dates) < 3:
                continue
            for group in combinations(dates[:6], min(4, len(dates))):
                test(x, s, group, p)
                count += 1
    for r in range(2, 5):
        determinant(r)
    print("PASS", count, "contact selections and", 15, "determinant tests")
