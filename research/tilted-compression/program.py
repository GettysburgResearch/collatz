"""Finite identity checks for Stride, Shadow and Marks, not asymptotic tests."""
from collections import Counter
from math import comb


def step(x):
    return x//2 if x % 2 == 0 else (3*x+1)//2


def tape(x, k):
    y = x
    counts = [0]
    numerators = [0]
    p = 0
    for j in range(k):
        b = y % 2
        p += b << j
        counts.append(counts[-1]+b)
        numerators.append(3**b*numerators[-1] + (b << j))
        y = step(y)
    assert y << k == x*3**counts[-1] + numerators[-1]
    return p, y, counts, numerators


def stride(k, m):
    q = next(i for i in range(k+1) if 3**i > 2**k)
    d = pow(3, -q, 1 << (k+m))
    groups = Counter()
    choices = []
    for z in range(1 << k):
        _, y, counts, nums = tape(d*z, k)
        if counts[-1] != q or any(3**a <= 2**i for i, a in enumerate(counts) if i):
            continue
        h, rem = divmod(z+nums[-1], 1 << k)
        assert rem == 0 and y % (1 << m) == h % (1 << m)
        assert 0 < 2*h < 2+3*k
        groups[h] += 1
        choices.append((h, z))
    assert k*len(choices) >= comb(k, q)
    h, _ = groups.most_common(1)[0]
    for r in range(1 << m):
        a = (d*(r-h)) % (1 << m) or 1 << m
        for h0, z in choices:
            if h != h0:
                continue
            x = (a << k) + d*z
            _, y, _, _ = tape(x, k)
            assert y % (1 << m) == r
            assert tape(y, m)[0] == tape(r, m)[0]
    return len(choices)


def shadow(k, m):
    q = k//2
    d = pow(3, -q, 1 << (k+m))
    tested = 0
    for z in range(1, (1 << k)+1):
        _, y, counts, nums = tape(d*z, k)
        if counts[-1] != q:
            continue
        h = 1+(nums[-1] >> k)
        for j in (0, 1, 9):
            state = tape(d*(z+(j << k)), k)[1]
            assert state == y + 3**q*d*j
            assert tape(state, m)[0] == tape(h+j, m)[0]
        tested += 1
    assert tested == comb(k, q)
    return tested


def marks(n, m):
    prefixes = [Counter() for _ in range(n-m+1)]
    pairs = Counter()
    shifts = 17*3**n
    for x in range(shifts, shifts+(1 << n)):
        p, _, counts, nums = tape(x, n)
        seen = []
        for j in range(n-m+1):
            if (3**counts[j]*x >> j) % (1 << m):
                continue
            y = (nums[j]+(1 << j)-1) >> j
            assert (p >> j) % (1 << m) == tape(y, m)[0]
            prefixes[j][p % (1 << j)] += 1
            for i in seen:
                pairs[i, j] += 1
            seen.append(j)
    for j, row in enumerate(prefixes):
        assert len(row) == 1 << j
        assert set(row.values()) == {1 << (n-j-m)}
        for i in range(j):
            assert pairs[i, j] <= 1 << (n-m-min(j-i, m))
            if j-i >= m:
                assert pairs[i, j] == 1 << (n-2*m)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to enforce all checks.")
    print("strict central prefixes", sum(stride(k, 5) for k in range(1, 12)))
    print("fair central prefixes", sum(shadow(k, 17) for k in range(2, 13)))
    for m in range(1, 13):
        marks(12, m)
    print("marks checked at N=12, m=1..12")
