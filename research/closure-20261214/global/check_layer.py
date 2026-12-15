"""Finite arithmetic identities in LAYER.md.  No limiting assertion tested."""

from functools import lru_cache
from math import comb


def require(b):
    if not b:
        raise AssertionError


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def run(x, n):
    q = 0
    for _ in range(n):
        q += x & 1
        x = step(x)
    return x, q


@lru_cache(None)
def m(n, y):
    if n == 0:
        return 0
    r = m(n-1, 2*y)
    if y % 3 == 2:
        r = max(r, 1 + m(n-1, (2*y-1)//3))
    return r


def inverse_check():
    count = 0
    for n in range(11):
        best = [0]*65
        # y >= x / 2^n, and every y has an even chain
        for x in range(1, (64 << n)+1):
            y, q = run(x, n)
            if y <= 64:
                best[y] = max(best[y], q)
        for y in range(1, 65):
            require(m(n, y) == best[y] == m(n, y+3**n))
            require(m(n+1, y)-best[y] in (0, 1))
            count += 1
    for w in range(1, 2048, 2):
        require(run(4*w+1, 3) == (step(w), 1))
    return count


def admissible(u, r):
    q = 0
    for s in range(r+1):
        if u <= 2:
            break
        if 22*s > 35*q:
            return False
        q += u & 1
        u = step(u)
    return True


def cut_check():
    count = 0
    # Exercise the cut and the alignment using short independent date limits.
    for x in range(3, 1501):
        for limit in (0, 3, 7, 12):
            y, j = x, 0
            scores, candidates = [], []
            for s in range(limit+1):
                if y <= 2:
                    break
                scores.append(22*s-35*j)
                if scores[-1] > max(scores[:-1], default=-1) and admissible(y, limit-s):
                    candidates.append((s, j, y))
                j += y & 1
                y = step(y)
            require(len(candidates) == 1)
            s, j, u = candidates[0]
            require(s == scores.index(max(scores)))
            for n in (1, 4):
                y, q = run(u, n)
                require(run(x, s+n) == (y, q+j))
                a = m(n+s, y)-q
                require(a >= j)
                require(m(n+s+1, y)-q in (a, a+1))
                count += 1
    return count


def mass(t, j):
    return comb(t, j) if 0 <= j <= t else 0


def tail(t, h):
    return sum(mass(t, j) for j in range(max(0, h), t+1))


def moving_check():
    count = 0
    for s in range(40):
        for j in range(-3, s+4):
            for bit in (0, 1):
                left = 2*tail(s, j)-tail(s+1, j+bit)
                right = bit*mass(s, j)-(1-bit)*mass(s, j-1)
                require(left == right)
                count += 1
    return count


if __name__ == "__main__":
    print("inverse cells", inverse_check())
    print("cut alignments", cut_check())
    print("binomial identities", moving_check())
