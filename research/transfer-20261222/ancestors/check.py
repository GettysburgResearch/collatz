"""Finite checks of the incoming character and ordinary bit restrictions.

Use Python 3.11+ with assertions enabled. No convergence test or unbounded
incoming search is used.
"""
from math import comb


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def iterate(x, n):
    for _ in range(n):
        x = step(x)
    return x


def parity(x):
    return iterate(x, x.bit_length()) & 1


def first_drop(x):
    y = x
    for i in range(1, x.bit_length()+1):
        y = step(y)
        if y < x:
            return i
    return None


def f4(a, b):
    """Product modulo w^2+w+1. The element w is encoded by 2."""
    t = a*(b & 1) ^ ((a << 1) if b & 2 else 0)
    return t ^ (7 if t & 4 else 0)


def incoming():
    # For each endpoint y, record the earliest arrival among smaller starts.
    limit = 1 << 14
    count = 0
    arrivals = [1000]*limit
    for a in range(1, limit):
        y = a
        for j in range(1, 41):
            y = step(y)
            if a < y < limit:
                arrivals[y] = min(arrivals[y], j)
    for j in (1, 2, 7, 40):
        for u in range(1, limit//4):
            b = [int(t <= j) for t in arrivals[4*u:4*u+4]]
            A = (1-b[0])*b[2]
            B = (1-b[1])*b[3]
            assert A == (u % 3 == 0)
            assert B == (u % 3 == 2)
            assert (2 ^ (3*A) ^ B) == (1, 2, 3)[u % 3]
            count += 1
    print("four-suffix decoders", count)


def rank():
    # For all functions on a three-bit cube over F4, compute degree and errors.
    tested = 0
    n = 3
    for a in range(4**(1 << n)):
        table = [(a >> (2*i)) & 3 for i in range(1 << n)]
        errors = sum(t != (1, 2, 3)[i % 3] for i, t in enumerate(table))
        for i in range(n):
            for j in range(1 << n):
                if j & (1 << i):
                    table[j] ^= table[j ^ (1 << i)]
        d = max((i.bit_count() for i, t in enumerate(table) if t), default=0)
        assert errors >= sum(comb(n, j) for j in range(n+1) if 2*j+d < n)
        tested += 1
    assert f4(2, 2) == 3 and f4(3, 2) == 1
    print("F4 distance tests", tested)


def tripling():
    tested = 0
    for k in range(1, 13):
        n = 4*k+2
        for v in (1, 3, 7, 21, 27, 635):
            for z in range(1 << k):
                mask = sum(16**i for i in range(k) if (z >> i) & 1)
                x, y = (v << n) | 15*mask, (3*v << n) | 45*mask
                assert y == 3*x
                assert (45*mask).bit_count() == (15*mask).bit_count() == 4*z.bit_count()
                expected = (v, 3*v) if not z else None
                s, t = iterate(x, n), iterate(y, n)
                assert ((s, t) == expected) if not z else s == t
                tested += 1
    print("tripling pairs", tested)


def native():
    tested = 0
    for k in range(1, 10):
        m = 4*k
        for z in range(1 << (m//2-1)):
            x = (15 << (m-1))-1-sum(4**i for i in range(m//2-1) if (z >> i) & 1)
            y = 2*x+1
            assert x.bit_length() == m+3 and y.bit_length() == m+4
            assert parity(y)-parity(x) == ((-1)**(k+1) if not z else 0)
            tested += 1
    print("native parity pairs", tested)


def survival_case(n):
    s = n-n.bit_length()-4
    # Reconstruct the raw prefix by preserving the chosen previous departures.
    a, q, free = 0, 0, []
    for i in range(1, n):
        odd = int(i > s or 3**q < 2**i)
        if iterate(a, i-1) % 2 != odd:
            a |= 1 << (i-1)
        if odd and i <= s:
            free.append(i-1)
        q += odd
    a |= 1 << (n-1)
    assert 3**(len(free)-1) < 2**s < 3**len(free)
    assert first_drop(a) is None
    return a, free


def descent():
    tested = 0
    for n in range(12, 33):
        a, free = survival_case(n)
        for z in range(1 << len(free)):
            y = a ^ sum(1 << i for j, i in enumerate(free) if (z >> j) & 1)
            expected = free[(z & -z).bit_length()-1]+1 if z else None
            assert first_drop(y) == expected
            tested += 1
    print("native descent launches", tested)


if __name__ == "__main__":
    assert __debug__
    incoming()
    rank()
    tripling()
    native()
    descent()
