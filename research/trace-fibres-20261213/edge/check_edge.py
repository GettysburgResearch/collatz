"""Cross-check modular inputs, affine intervals and first-cut rounding exactly."""
from collections import Counter
from math import isqrt


def steps(x, n, d=1):
    q = 0
    C = 0
    for j in range(n):
        if x & 1:
            x = 3*x+d
            q += 1
            C = 3*C + 2**j
        x //= 2
    return x, q, C


def check(m, h):
    N = 2*m
    L = N+h
    W = 1 << N
    inv = pow(3**m, -1, 1 << L)
    hits = Counter()
    threshold = 0
    for a in range(1, W+1):
        x = (inv*a-1) % (1 << L) + 1
        _, q, C = steps(x, N)
        if q >= m:
            continue
        den = 3**(m-q)
        y = den*C//W + 1
        assert W*y == den*C + a
        Q = steps(x, L)[1]
        assert q + steps(y, h, den)[1] == Q
        if Q < m:
            continue
        threshold += 20*(Q-m) >= 11*h
        t = next(t for t in range(N+1, L+1) if steps(x, t)[1] == m)
        _, _, B = steps(x, t)
        Y = (B+a)//2**t
        assert Y*2**t == B+a
        assert Y > 0 and Q == m+steps(Y, L-t)[1]
        hits[t, Y] += 1

    candidates = Counter()
    for t in range(N+1, L+1):
        for u in range(1 << (t-1)):
            if u.bit_count() != m-1:
                continue
            C = 0
            while u:
                bit = u & -u
                C = 3*C+bit
                u -= bit
            C = 3*C + 2**(t-1)
            Y = (C >> t)+1
            if Y*2**t-W <= C:
                candidates[t, Y] += 1
    assert hits == candidates
    score = sum(c for (t, Y), c in candidates.items() if 20*steps(Y, L-t)[1] >= 11*h)
    assert score == threshold
    return W, sum(hits.values()), score


if __name__ == "__main__":
    rows = [check(m, h) for m in range(1, 9) for h in {isqrt(m), 4}]
    print("inputs, late crossings, threshold hits", *map(sum, zip(*rows)))
