"""Small exact checks of the square obstruction and the fixed-loss example."""
from collections import Counter
from itertools import combinations_with_replacement
from math import isqrt, prod

from check_fields import chi, step, tv


def odd(x):
    return x // (x & -x)


def readings(x, d):
    result = []
    for _ in range(d):
        z = odd(x)
        result.append(z)
        x = step(z)
    return tuple(result)


def factors(x):
    ans = Counter()
    j = 2
    while j*j <= x:
        while x % j == 0:
            ans[j] += 1
            x //= j
        j += 1
    if x != 1:
        ans[x] += 1
    return ans


def pool_checks():
    d = 5
    paths = []
    for x in range(512, 640):
        path = readings(x, d)
        maps = [factors(z) for z in path]
        private = []
        later = set()
        for mult in maps[::-1]:
            private.append({p for p in mult if mult[p] == 1 and p not in later})
            later.update(mult)
        paths.append((path, maps, private[::-1]))
    comparisons = matches = 0
    for mask in range(1, 2**d):
        idx = [j for j in range(d) if mask >> j & 1]
        values = [prod(path[j] for j in idx) for path, _, _ in paths]
        for i, t in combinations_with_replacement(range(len(paths)), 2):
            pair = values[i] * values[t]
            if isqrt(pair)**2 == pair:
                pool = set().union(*(paths[i][1][j] for j in idx))
                assert paths[t][2][idx[0]] <= pool
                matches += 1
            comparisons += 1
    return comparisons, matches


def fixed_loss():
    groups = tests = 0
    for h, l in ((0, 12), (1, 14)):
        n = 2**l
        d = l - h
        k = 2**(h+1) + 1
        v = n // 4**(k+1)
        found = set()
        number = 0
        for y in range(v, 2*v):
            if y % 6 != 1:
                continue
            for a in range(1, k+1):
                z = (4**a*y - 1)//3
                x = z
                while x < n:
                    x *= 2
                assert x < 2*n and x not in found
                found.add(x)
                assert readings(x, 2) == (z, y)
            number += 1
        assert number > 0
        groups += number
        for p in (7, 65537):
            words = Counter(tuple(chi(z, p) for z in readings(x, d))
                            for x in range(n, 2*n))
            assert tv(words, d) * n >= (k - 2**(h+1)) * number
            tests += 1
    return groups, tests


def jacobi(a, m):
    return prod(chi(a, p)**v for p, v in factors(m).items())


def complete_sums():
    tests = 0
    for r in range(1, 65):
        total = sum(jacobi(r, m) for m in range(1, 8*r, 2))
        assert (total > 0) == (isqrt(r)**2 == r)
        assert total >= 0
        tests += 1
    return tests


if __name__ == "__main__":
    print("Selected pair products and square matches", pool_checks())
    print("Shared tails and fixed-loss tests", fixed_loss())
    print("Complete odd-modulus Jacobi sums", complete_sums())
