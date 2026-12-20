"""Finite common-prefix replay for AFTER, Python 3.10 or later.

One Dyck block for every setting. Both local contributions go into the high
word in this test, so this exercises the common-advice construction, not
separation of the two parties. See check_cut.py for separated examples.
"""
from random import Random
from itertools import product
from check_inner import A, B, local_sum
from check_communication import numerator, step


def make_word(D, seed):
    rng = Random(seed)
    seq = [1, 0]*(D//2)
    rng.shuffle(seq)
    s, idx, low = 0, 0, 0
    for i, bit in enumerate(seq, 1):
        s += 2*bit-1
        if s < low:
            low = s
            idx = i
    return seq[idx:]+seq[:idx]


def fixed_low(n, seed):
    t = n-1
    h = n//25
    k = t-h
    L = 23*n//50
    H = h+L
    D = (99999*H//100000) & ~1
    m = 13*(h//(2*13*59))
    assert n % 1200 == 0 and m == 13
    goal = 1 << (t+n//40)
    lo, hi = 0, n
    while hi-lo > 1:
        pivot = (lo+hi)//2
        if 3**pivot < goal:
            lo = pivot
        else:
            hi = pivot
    S = hi
    s = S-34*m
    u = D//2
    assert 1 << (2*H) <= 3**s <= 1 << (12*H)
    w = make_word(D, seed)
    level = 0
    for b in w:
        level += 2*b-1
        assert level >= 0
    assert level == 0
    r = s-u
    assert 0 < r < k-D
    C = (3**r-(1 << r))*3**u + (numerator(w) << (k-D))
    a = (-C*pow(3, -s, 1 << k)) % (1 << k)
    post = (3**s*a+C) >> k
    return a, post, s, k, h, L, m, S


def replay(n, seed):
    a, r, s, k, h, L, m, S = fixed_low(n, seed)
    t, p = n-1, h-59*m
    J = 118*n//100
    M = 1 << h
    C = B*pow(A, -1, M) % M
    for x, y in product((0, 1), repeat=2):
        target = (local_sum([x], 0, C, m, h-1)
                  + local_sum([y], 1, C, m, h-1)-pow(C, m, M)) % M
        q = M+(pow(3, -s, M)*(target-r)) % M
        X = a+(q << k)
        assert X.bit_length() == n
        z = X
        odds = after = peak = 0
        tau = None
        for i in range(1, t+L+1):
            odds += z & 1
            if i > t:
                after += z & 1
                peak = max(peak, abs(2*after-(i-t)))
            z = step(z)
            if i == k:
                assert z % M == target and z == r+3**s*q
            if i == t:
                assert odds == S+(1-x*y)*p
            if i == J:
                if x*y:
                    assert (z << (n//200)) < X
                else:
                    assert z > (X << (n//200))
            if 100*i <= 108*n:
                assert z > X
            if z < X and tau is None:
                tau = i
        assert 150*peak <= n
        assert tau is not None
        bounds = (108, 116) if x*y else (122, 146)
        assert bounds[0]*n < 100*tau < bounds[1]*n
        print("inputs", x, y, "bits", n, "first drop", tau,
              "max doubled tail discrepancy", peak)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("requires Python assertions")
    replay(38400, 20261220)
