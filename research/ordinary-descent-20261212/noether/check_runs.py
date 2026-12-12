"""Finite property checks for RUNS.md, including clipped runs and missing bands."""
from math import log2
from random import Random

GAMMA = log2(3)


def changes(n):
    return n ^ (n << 1)


def lower(s):
    assert s
    return 1 + (s if s > 0 else -1-s).bit_length()


def runs(z, K):
    """Return the runs with tops at most K, and the upper clipped length."""
    e = changes(z)
    bottom = (z & -z).bit_length()-1
    assert K >= bottom
    v = bottom
    result = []
    for j in range(bottom+1, K+1):
        if e >> j & 1:
            if j > v+1:
                k = ((z+(1 << (j-1))) >> j)
                s = z - (k << j)
                assert k & 1 and s and lower(s) == v+1
                result.append((v+1, j, k, s))
            v = j
    clipped = max(0, K-v-1)
    if clipped:
        s = (z + (1 << K)) % (1 << (K+1)) - (1 << K)
        assert s and K-lower(s) == clipped
    return result, clipped


def lifetime(v, s):
    t = 0
    while lower(s) < v:
        t += 1
        s *= 3
    return t


def check_low(d, m, K):
    assert d > 0 and d & 1 and 1 <= K < m
    z = d
    N = [0]*(K+2)
    mask = (1 << K)-1
    F = 0
    births = []
    lives = {}
    clips = 0
    for t in range(m):
        e = changes(z)
        F += (e & mask).bit_count()
        seq, c = runs(z, K)
        clips += c
        if c and t+1 < m:
            _, nxt = runs(z*3, K)
            assert max(0, c-2) <= nxt <= c-1
        for j in range(K):
            if e >> j & 1:
                lives[t, j] = 0
        for u, v, k, s in seq:
            tau = lifetime(v, s)
            assert 1 <= tau <= K and abs(v-u-GAMMA*tau) <= 2
            for j in range(u, v):
                lives[t, j] = tau
            if t == 0 or k % 3:
                if t:
                    assert all(lives[t-1, j] == 0 for j in range(u+1, v))
                births.append((t, u, v))
                for i in range(1, tau+1):
                    N[i] += 1
        z *= 3
    assert N[1] <= F
    assert clips <= (0.75*K+1)*m + K**2
    T = None
    S = F
    for J in range(1, K+1):
        D = (3**J).bit_length()+2
        cells = set()
        miss = 0
        for t, u, v in births:
            for j in range(u+1, v-D):
                if t < J:
                    miss += 1
                else:
                    for h in range(t-J, t):
                        assert (h, j) not in cells
                        assert lives[h, j] <= J
                        cells.add((h, j))
        assert miss <= K
        S += (GAMMA*J+2)*N[J]
        H = sum(N[J+1:])
        assert S >= len(cells)
        assert S >= J*(GAMMA*H-6*N[J]-K)
        prev = T
        T = S + GAMMA*J*H
        if J == 1:
            assert T <= 70*F+K
        else:
            assert T <= (1+0.5/(J-1)+10/(J-1)**2)*prev+K/2
    assert m*(K/4-1)-K**2 <= T


def check_orbit(n, times):
    assert n & 1
    z = [n]
    shifts = [0]
    for _ in range(times):
        z.append(3*z[-1]+(1 << shifts[-1]))
        shifts.append((z[-1]&-z[-1]).bit_length()-1)
    for t, a in enumerate(shifts):
        seq, c = runs(z[t], z[t].bit_length())
        assert c == 0
        for u, v, k, s in seq:
            assert s % (1 << a) == 0
            M = min((v-u)//2, times+1-t)
            p = k
            for j in range(M):
                assert z[t+j] == (p << v)+s
                assert lower(s) <= u+2*j < v
                assert s % (1 << shifts[t+j]) == 0
                assert (changes(z[t+j]) >> (v+2)) == (changes(p) >> 2)
                p *= 3
                s = 3*s + (1 << shifts[t+j])


def main():
    cases = 0
    for d in range(1, 1 << 10, 2):
        check_low(d, 22, 15)
        cases += 1
    rand = Random(913)
    for K in (5, 17, 37, 64):
        for d in [1, 3, 7, 2**K+1, 2**K-1, (2**(2*K)-1)//3,
                  2**(2*K)+3, 2**(2*K)-3, rand.getrandbits(2000)|1]:
            check_low(d, K+17, K)
            cases += 1
    print("Low-window cases", cases)
    cases = 0
    for x in range(1, 513, 2):
        check_orbit(x, 15)
        cases += 1
    for L in (30, 67, 129, 256):
        for x in [2**L-1, 2**L+1, 2**L-3, 2**L+3,
                  (2**(2*L)-1)//3, rand.getrandbits(L)|1]:
            check_orbit(x, L//2)
            cases += 1
    print("Odd orbit cases", cases)


if __name__ == "__main__":
    main()
