"""Exact periodic transfer and short/long divisor identities."""
from collections import Counter
from fractions import Fraction as F
from functools import cache
from itertools import product
from math import comb, gcd

from check_fields import affine, path, words


def pi(j, q):
    if q < 0 or q > j:
        return F(0)
    return F(comb(j, q), 2**j)


@cache
def suffix_counts(k):
    result = Counter()
    for w in product((0, 1), repeat=k):
        q, c = affine(w)
        d = q[-1]
        result[d, c[-1] * pow(2, -k, 3**d) % 3**d] += 1
    return result


@cache
def density(j, q, m):
    if q < 0 or q > j:
        return (F(0),) * 3**m
    k = min(j, m)
    result = [F(0)] * 3**m
    for (d, c), count in suffix_counts(k).items():
        weight = pi(j-k, q-d) * F(count * 3**d, 2**k)
        for i in range(c, 3**m, 3**d):
            result[i] += weight
    assert sum(result, F(0)) == pi(j, q) * 3**m
    return tuple(result)


@cache
def variation(j, q, m):
    before = density(j, q, m)
    after = density(j, q, m+1)
    return sum(abs(a - before[i % len(before)])
               for i, a in enumerate(after)) / len(after)


def transfers():
    calls = inequalities = 0
    for m in range(4):
        for j in range(9):
            for q in range(j+2):
                even = density(j, q, m)
                odd = density(j, q-1, m)
                for y, value in enumerate(density(j+1, q, m+1)):
                    recovered = even[2*y % len(even)] / 2
                    if y % 3 == 2:
                        recovered += 3 * odd[(2*y-1)//3 % len(odd)] / 2
                    assert recovered == value
                    calls += 1
                if j > m:
                    rhs = sum(pi(j-m-1, q-r) * variation(m+1, r, m)
                              for r in range(m+2))
                    assert variation(j, q, m) <= rhs
                    inequalities += 1
                else:
                    assert variation(j, q, m) == 0
    return calls, inequalities


def divisors():
    checks = common = 0
    for initial in range(1, 4096, 2):
        states = path(initial, 19)
        w = words(initial, 19)
        q, c = affine(w)
        for j in range(1, 20):
            endpoint = states[j]
            assert c[j] > 0
            assert gcd(initial, endpoint) == gcd(initial, c[j])
            slope = F(3**q[j], 2**j)
            shift = sum(F(3**(q[j]-q[t+1]), 2**(j-t))
                        for t in range(j) if w[t])
            assert endpoint - initial * slope == shift
            assert endpoint / slope - initial == shift / slope
            checks += 1
            common += int(gcd(initial, endpoint) > 1)
    return checks, common


if __name__ == "__main__":
    print("Periodic transfers and variation bounds", transfers())
    print("Integer displacements and nontrivial shared divisors", divisors())
