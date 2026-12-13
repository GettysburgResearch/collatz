"""Exact checks for MASKS, ASCENTS, and MAXIMUM.

Finite indicators, changes of measure, and deterministic path cuts only.
"""
from fractions import Fraction as F
from itertools import product
from math import comb

from check_clocks import T, require


def bits(k):
    return product((0, 1), repeat=k)


def values(a, w):
    s = [F(1)]
    for b in w:
        s.append(s[-1]*a**b/2)
    return s


def local_count(s, h, t):
    # On log scores strict new minima are descent records.
    count = 0
    for i in range(len(s)):
        if any(y <= s[i] for y in s[max(0, i-h):i]):
            continue
        for y in s[i+1:i+h+1]:
            if y < s[i]:
                break
            if y > t*s[i]:
                count += 1
                break
    return count


def rising():
    trials = allowed = 0
    for w in bits(10):
        for a in (F(3), F(7, 2)):
            s = values(a, w)
            for h in (3, 5, 7):
                valid = all(s[j] < s[i] for i in range(11)
                            for j in range(i+h, min(11, i+2*h+1)))
                for t in (2, 3):
                    count = local_count(s, len(s), t)
                    require((count > 0) ==
                            any(s[j] > s[i]*t for j in range(11)
                                for i in range(j)))
                    if valid:
                        require(count == local_count(s, h, t))
                        allowed += 1
                    trials += 1
    return trials, allowed


def tilted():
    # For a=3 the positive root is exactly one.
    trials = 0
    for n, threshold in product(range(1, 11), (F(3, 2), F(2), F(4))):
        fair = F(0)
        changed = F(0)
        for w in bits(n):
            s = values(F(3), w)
            for ratio in s[1:]:
                if ratio < 1:
                    break
                if ratio > threshold:
                    fair += F(1, 2**n)
                    changed += F(3**sum(w), 4**n)/ratio
                    break
        require(fair == changed)
        trials += 1
    return trials


def ratios():
    trials = 0
    for n in range(1, 23):
        for m in range(n+1):
            for s, k in product(range(n+1), range(m+1)):
                if not (0 <= s-k <= n-m):
                    continue
                a = F((2**m)*comb(n-m, s-k), comb(n, s))
                b = F(1)
                for i in range(m):
                    b *= F(2*(s-i if i < k else n-s-(i-k)), n-i)
                require(a == b)
                trials += 1
    return trials


def cuts():
    trials = 0
    for x in range(1, 1025):
        z, u, q = x, F(1), 0
        path = [z]
        while z > 1:
            if z % 2:
                q += 1
                u *= F(3*z, 3*z+1)
            z = T(z)
            path.append(z)
            require(len(path) < 1000)
            require(F(z, x)*u == F(3**q, 2**(len(path)-1)))
        for k in (0, len(path)//4, len(path)//2, 3*len(path)//4):
            m = min(path[:k+1])
            actual = max(F(z, min(path[:i+1])) for i, z in enumerate(path[:k+1]))
            cut = path.index(m)
            before = max(F(z, min(path[:i+1]))
                         for i, z in enumerate(path[:cut+1]))
            after = F(max(path[cut:k+1]), m)
            require(actual == max(before, after))
            trials += 1
    return trials


if __name__ == "__main__":
    print("Record tests, short comparisons", rising(),
          "tilted identities", tilted(), "binomial ratios", ratios(),
          "minimum cuts", cuts())
