"""Local observations, grid domination and the elementary visit split."""
from collections import Counter
from math import comb
from fractions import Fraction


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def path(x, m):
    a = [x]
    for _ in range(m):
        a.append(step(a[-1]))
    return a


def check_observations():
    tests = 0
    for x in range(1, 257):
        a = path(x, 90)
        for target in (1, 5, 8, 17):
            flags = [y == target and y not in a[:i] for i, y in enumerate(a)]
            tail = [y == target and y not in a[1:i] for i, y in enumerate(a) if i]
            assert sum(flags) <= 1
            assert all(p <= q for p, q in zip(flags[1:], tail))
            tests += len(tail)
        for r in (1, 2, 5):
            pieces, seen = [], set()
            for i, y in enumerate(a):
                if a[:i].count(y) >= r:
                    break
                if not pieces or y in seen:
                    seen = set()
                    pieces.append([])
                pieces[-1].append(y)
                seen.add(y)
            assert len(pieces) <= r
            assert all(len(p) == len(set(p)) for p in pieces)
            for bound in (1, 6, 29, 128):
                def flags(l):
                    count = Counter()
                    ret = []
                    for y in l:
                        count[y] += 1
                        ret.append(y <= bound and max(count.values()) <= r)
                    return ret
                f = flags(a)
                assert sum(f) == sum(y <= bound for p in pieces for y in p)
                assert all(p <= q for p, q in zip(f[1:], flags(a[1:])))
                tests += len(a)-1
    return tests


def check_rounding():
    tests = 0
    for l in (80, 100, 128, 211, 331, 501, 1024):
        a = 2
        K = next(i for i in range(1, l) if (i+1)**10 > l)
        for V in (2**(l-1)+1, 15*2**(l-4), 2**l):
            for q in range((45*l+99)//100, (55*l)//100+1):
                U = V*3**(a+q-K)//2**l
                r = (U-1).bit_length()
                assert 2*l <= 3*r and 10*r <= 9*l and K**5 <= r
                g = 2**(r-(r**3-1).bit_length())
                V1 = ((U+g-1)//g)*g
                assert (V1-1).bit_length() == r
                assert U <= V1 and (V1-U)*r**3 <= 2*U
                assert Fraction(1, U) <= (1+Fraction(2, r**3))/V1
                tests += 1
    return tests


def check_visits():
    tests = 0
    for m in range(1, 15):
        cnt = Counter()
        for x in range(1, 2**m+1):
            a = path(x, m)
            q = sum(y % 2 for y in a[:-1])
            cnt[q] += 1
            assert a[-1]*2**q <= 6**q+3**q-2**q
            if 3**(q+2) <= 2**m:
                assert a[-1]*2 <= 2**m
            tests += 1
        assert all(cnt[q] == comb(m, q) for q in range(m+1))
        for x in (27, 871, 6171, 77031):
            a = path(x, 400)
            i = next(i for i, y in enumerate(a) if y in a[:i])
            a = a[:i]
            small = [j for j in range(len(a)-m) if a[j] <= 2**m and
                     3**(2+sum(y % 2 for y in a[j:j+m])) <= 2**m]
            destinations = {a[j+m] for j in small}
            assert len(destinations) == len(small)
            assert all(y <= 2**(m-1) for y in destinations)
            big = sum(c for q, c in cnt.items() if 3**(q+2) > 2**m)
            assert sum(2**(m-1) < y <= 2**m for y in a) <= big+m
    return tests


if __name__ == "__main__":
    print("Observation inequalities", check_observations())
    print("Upward rounding tests", check_rounding())
    print("Visit-split starts", check_visits())
