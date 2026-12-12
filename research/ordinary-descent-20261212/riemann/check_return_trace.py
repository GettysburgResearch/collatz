"""Exhaustive finite checks of the return-word and marking identities."""

from collections import defaultdict
from fractions import Fraction as Q
from itertools import combinations
from math import comb, exp


def path(x, length):
    sites = [x]
    grade = [0]
    product = [Q(1)]
    for _ in range(length):
        odd = x & 1
        product.append(product[-1] * (Q(3*x, 3*x+1) if odd else 1))
        grade.append(grade[-1] + odd)
        x = (3*x+1)//2 if odd else x//2
        sites.append(x)
    return sites, grade, product


def check(n):
    length = 2*n
    K = Q(4**n, 3**n)
    # A rational lower bound on U and integer terminal cap suffice here.
    Y = int(exp(n**(2/3)))
    assert Y < 3**n
    word_data = {}
    count = 0
    for ones in combinations(range(length), n):
        B = sum(3**(n-r-1) * 2**i for r, i in enumerate(ones))
        y = B * pow(4**n, -1, 3**n) % 3**n
        assert y % 3
        x, rem = divmod(4**n*y - B, 3**n)
        assert x > 0 and rem == 0
        if 3 <= y <= Y and Y*x >= K*y:
            table = path(x, length)
            sites, grade, product = table
            assert tuple(i for i in range(length) if sites[i] & 1) == ones
            assert sites[-1] == y and grade[-1] == n
            assert product[-1] == x / (K*y)
            assert (x, y) not in word_data
            word_data[x, y] = B
        count += 1
    assert count == comb(length, n)

    exact = set()
    raw = set()
    signed_sum = [Q(0), Q(0)]
    split_sum = [Q(0), Q(0)]
    hits = defaultdict(set)
    for x in range(1, int(Y*K)+1):
        sites, grade, product = path(x, length)
        y = sites[-1]
        if not (3 <= y <= Y and grade[-1] == n and Y*x >= K*y):
            continue
        raw.add((x, y))
        v = y & -y
        z = y // v
        sign = 1 if v == 1 else -1
        k, r = divmod(x, z)
        if not r:
            exact.add((x, y))
            assert word_data[x, y] == (v*4**n - k*3**n)*z
            hits[v, k].add(z)
        for mode in (0, 1):
            if mode == 1 and r:
                continue
            h = k if mode else x
            signed_sum[mode] += sign * (1 - product[-1]) / h
            for t, a in enumerate(sites[:-1]):
                if a % 2 == 0:
                    continue
                V = product[-1] / product[t]
                assert Q(a) * Q(2**t, 3**grade[t]) == K*y*V
                delta = Q(1, 3*a+1) / ((v if mode else y) * K * V)
                assert delta == product[t] / ((3*a+1)*h)
                split_sum[mode] += sign * delta

    assert signed_sum == split_sum
    assert raw == set(word_data)
    divisors = {
        (x, y) for (x, y), B in word_data.items() if B % (y // (y & -y)) == 0
    }
    assert divisors == exact
    if n == 4:
        assert {5, 11}.issubset(hits[1, 3])
    return count, len(raw), len(exact)


if __name__ == "__main__":
    values = [check(n) for n in range(1, 10)]
    print("Checked balanced words, trit matches, exact multipliers:",
          tuple(map(sum, zip(*values))))
