"""Deterministic finite checks for WINDOW.md, PROBES.md and GUARD.md.

No test of asymptotic probabilities or convergence of a trajectory.
"""

from fractions import Fraction as Q
from math import isqrt


def advance(x, t):
    q = 0
    for _ in range(t):
        odd = x & 1
        q += odd
        x = (3*x+1)//2 if odd else x//2
    return x, q


def parity(x, t):
    return advance(x, t)[0] & 1


def response(x, t, K):
    assert 0 < x < 1 << (t-1)
    assert K >= t
    y = x << (K-t)
    leader = 1 << (K+1)
    first = parity(leader | y, K)
    second = parity(leader | y | (1 << (K-1)), K)
    assert first == parity(x, t)
    assert first ^ second == advance(x, t)[1] % 2
    return first ^ second


def test_corners():
    for t in range(1, 11):
        for x in range(1 << (t+1)):
            delta = parity(x, t) ^ parity(x ^ (1 << (t-1)), t)
            assert delta == ((advance(x, t)[1] ^ (x >> (t-1))) & 1)
    probes = changes = 0
    for n in range(2, 9):
        j, N = n+2, 12
        K = j+2*N
        values = {}
        for x in range(1 << n, 2 << n):
            H = [response(x, t, K) for t in range(j, K+1, 2)]
            for v in range(N):
                t = j+2*v
                assert H[v] ^ H[v+1] == parity(x, t) ^ parity(x, t+1)
            values[x] = H
        for x, H in values.items():
            for i in range(n):
                y = x ^ (1 << i)
                R = [a ^ b for a, b in zip(H, values[y])]
                cost = sum(a ^ b for a, b in zip(R, R[1:]))
                probes += 1
                changes += cost
                if advance(x, j)[0] <= 2:
                    gap = advance(y, K)[1] - advance(y, j)[1] - N
                    assert cost >= abs(gap)
                    if advance(y, j)[0] <= 2:
                        assert cost == 0
                assert cost <= 2*min(sum(R), N+1-sum(R))
    print("Four-corner edges", probes, "total changes", changes)


def lifted(x, j, d, h, L, U):
    k = j+d
    mod = 1 << (h+L)
    mask = (1 << L) - 1
    assert 0 < x < 1 << j and d >= 0 and d % 2 == 0
    leader = 1 << (k+h+L)
    A = leader + (U << k) + x
    B = leader + ((pow(3, d//2, mod)*U % mod) << k) + (x << d)
    y, q = advance(x, k)
    z, r = advance(x, j)
    a = (pow(3, q, mod)*U+y) % mod
    b = (pow(3, r+d//2, mod)*U+z) % mod
    assert a == advance(A, k)[0] % mod
    assert b == advance(B, k)[0] % mod
    first, second = advance(A, k+h)[0], advance(B, k+h)[0]
    assert first & mask == advance(a, h)[0] & mask
    assert second & mask == advance(b, h)[0] & mask
    diff = bool((first ^ second) & mask)
    assert diff == any(parity(first, t) != parity(second, t) for t in range(L))
    if z in (1, 2):
        assert q == r+d//2 and y == z and not diff
    return A, B, diff


def test_lifts():
    trials = changes = 0
    for j, d, h, L in [(4, 2, 4, 1), (6, 6, 5, 2), (7, 8, 3, 3)]:
        for x in range(1 << (j-1), 1 << j):
            i = x % (j-1)
            for U in range(1 << (h+L)):
                A, B, u = lifted(x, j, d, h, L, U)
                C, D, v = lifted(x ^ (1 << i), j, d, h, L, U)
                assert A ^ C == 1 << i
                assert B ^ D == 1 << (i+d)
                changes += u != v
                trials += 1
    print("Paired terminal lifts", trials, "changed tests", changes)


def test_stabilizers():
    total = 0
    for h in range(3, 9):
        m = 1 << (h+1)
        table = [parity(x, h) for x in range(m)]
        for x in range(m//2):
            assert table[x] ^ table[x+m//2] == 1
        powers = {pow(3, k, m) for k in range(m)}
        assert len(powers) == m // 4
        for a in powers:
            for b in range(m):
                fixes = all(table[(a*x+b) % m] == table[x] for x in range(m))
                assert fixes == (a == 1 and b == 0)
                total += 1
    print("Affine stabilizer tests", total)


def test_guards():
    assert Q(5, 4)**5 / Q(3, 2)**3 == Q(3125, 3456) < Q(10, 11)
    assert Q(12289, 4096)**3 < 28
    assert 1+5*(Q(100, 11)+Q(49, 4)) < 108
    assert Q(128, 128-36)**128 == Q(32, 23)**128 < 2**64
    assert 16*Q(2, 3)**7 < 1
    assert Q(4, 7)*Q(15, 16) > Q(51, 100)
    segments = 0
    for x in range(4097, 12289):
        y = x
        grade = 0
        seen = set()
        for j in range(1, 33):
            if y <= 4096 or y in seen:
                break
            seen.add(y)
            grade += y & 1
            y = advance(y, 1)[0]
            assert 2**j*y <= 2**64 * 3**grade*x
            assert 2**j*y <= (j+1)*3**grade*x
            segments += 1
    print("Distinct segments", segments)
    cases = accepts = 0
    for n in (90, 96, 100, 128, 150):
        k = 0
        while 4**(k+1) <= 4**n*3**(k+1):
            k += 1
        assert 4**k <= 4**n*3**k < 4**(k+1)
        s = isqrt(k)
        ell = k.bit_length()
        R = s//(2*ell)
        assert s >= 7 and R >= 1
        P = (k+R-1)//R
        L = 16*P
        assert R*P >= k
        assert (k+1)**(2*R) <= 2**s
        for i in range(50):
            x = 2**n + ((3**(2*i+1)+7**(i+20)) % 2**n)
            y, q = advance(x, k)
            _, q_late = advance(y, L)
            if 2*q+s <= k and 100*q_late <= 51*L:
                # These starts exceed 1. Entry to 2 by k must have
                # included 1 by k unless k is the first visit to 2.
                # Check the first arrival directly.
                a = x
                for _ in range(k):
                    if a == 1:
                        break
                    a = advance(a, 1)[0]
                assert a == 1
                accepts += 1
            cases += 1
    assert 0 < accepts < cases
    print("Lookahead checks", cases, "accepted", accepts)


if __name__ == "__main__":
    test_corners()
    test_lifts()
    test_stabilizers()
    test_guards()
