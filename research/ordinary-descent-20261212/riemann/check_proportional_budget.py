"""Exact finite tests for REVERSE.md and PROPORTIONAL_BUDGET.md.

The tests use integers or rational numbers throughout. They check the
competitor translation, block multiplicities and clock arithmetic.
They do not estimate an asymptotic constant.
"""
from collections import defaultdict, Counter
from fractions import Fraction
from itertools import accumulate, groupby
from random import Random

from check_budget import crossings, data, run, source, trit, words


def check_competitors(n, A):
    table = crossings(n, 2**A)
    roots = {}
    signs = Counter()
    for w in words(n):
        x = source(w) + 2**n
        states = run(x, w)
        y = states[-1]
        for j, bit in enumerate(w):
            if bit == 0:
                continue
            c, s = w[:j], w[j:]
            b, cs = data(s)
            f, cc = data(c)
            for v in table[b, y % (3**b)]:
                d = len(s) - len(v)
                if d < 0:
                    continue
                _, cv = data(v)
                z, rem = divmod(y*2**len(v)-cv, 3**b)
                assert rem == 0 and z > 0 and run(z, v)[-1] == y
                bn, rem = divmod(2**d*cv-cs, 3**b)
                assert rem == 0 and states[j] == 2**d*z + bn
                assert (2**(d+j)*z - cc + 2**j*bn) % (3**f) == 0
                key = c, d, z, bn
                assert roots.setdefault(key, x) == x
                signs[(bn > 0) - (bn < 0)] += 1
                U = 1 + 5*sum(Fraction(2**i, 3**sum(v[:i]))
                              for i in range(0, len(v), 4))
                assert 1 + Fraction(cv, 3**b) <= U
    assert signs[-1] and signs[0] and signs[1]
    return signs


def decode(y, table, L, depth, cost=1):
    if depth == 0:
        yield (), y, cost
        return
    for e in range(L+1):
        block = table[e, y % (3**e)]
        size = len(block)
        for w in block:
            x, rem = divmod(y*2**L-data(w)[1], 3**e)
            assert x > 0 and rem == 0 and run(x, w)[-1] == y
            for grades, root, D in decode(x, table, L, depth-1, cost*size):
                yield grades + (e,), root, D


def check_decoder(L, depth):
    table = defaultdict(list)
    for w in words(L):
        table[sum(w), trit(w)].append(w)
    leaves = max_branch = 0
    for y in range(1, 61):
        groups = defaultdict(list)
        seen = set()
        for grades, x, cost in decode(y, table, L, depth):
            assert x not in seen
            seen.add(x)
            groups[grades].append(cost)
            leaves += 1
            max_branch = max(max_branch, cost)
        for costs in groups.values():
            assert sum(Fraction(1, v) for v in costs) <= 1
            assert all(k <= v for k, v in enumerate(sorted(costs), 1))
    assert max_branch > 1
    return leaves, max_branch


def centered(a, N):
    return (a + N//2) % N - N//2


def check_clock():
    rng = Random(20261212)
    count = 0
    for h in range(3, 15):
        order = 2**(h-2)
        assert {pow(3, i, 2**h) for i in range(order)} == {
            z for z in range(2**h) if z % 8 in {1, 3}}
        for k in range(5):
            # The first test in the seed argument exposes at least
            # two new bits after the bottom three, later tests four.
            for p in (h-2, h-4):
                if p < 3:
                    continue
                for _, group in groupby(
                        sorted(range(2**h), key=lambda a: a % 2**p),
                        key=lambda a: a % 2**p):
                    distances = [abs(centered(3**k*z, 2**h)) for z in group]
                    assert 2*sum(4*d >= 2**h for d in distances) >= 2**(h-p)
    for l in range(1, 50):
        for s in range(4):
            for q in (1, 3, 15, 2187):
                u = rng.randrange(-1001, 1002, 2)
                h, d0, A0 = 19, 512, 256
                K = rng.choice([-7, -1, 1, 3])*3**(A0+3)
                v = d0 + 4*(l-1) + s
                b = q*K - u*2**v
                removed = list(accumulate((rng.randrange(5)
                                           for _ in range(l+5)), initial=0))
                A = A0 - removed[l]
                z = (-u*pow(q*3**(A+3), -1, 2**h)) % 2**h
                for i, k in enumerate(removed):
                    d = d0 + 4*i
                    a = A0 - k + 3
                    P = K // 3**a
                    assert P*3**a == K and abs(P) <= 2**(d-12)
                    r = centered(b*pow(q*3**a, -1, 2**d), 2**d)
                    if i < l:
                        assert r == P
                    elif d <= v+h:
                        zi, rem = divmod(r-P, 2**v)
                        assert rem == 0
                        assert (zi - z*3**(k-removed[l])) % 2**(d-v) == 0
                        if 4*abs(centered(zi, 2**(d-v))) >= 2**(d-v):
                            assert abs(r) > 2**(d-12)
                        count += 1
    return count


if __name__ == '__main__':
    print("Competitors by translation sign", check_competitors(12, 1))
    print("Leaves and maximum product", check_decoder(5, 3))
    print("Clock observations", check_clock())

