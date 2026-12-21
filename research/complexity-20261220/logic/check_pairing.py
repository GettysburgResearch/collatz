"""Tests for PAIRING.md. Run with check_machine.py available."""
from check_machine import (
    T, cell_bits, compile_start, scan, schedule, step, symbol, valuation,
)


def prefix(x, length, A):
    c = count = 0
    for j in range(length):
        if x & 1:
            c = 3*c + (1 << j)
            count += 1
        x = step(x, A)
    return c, count, x


def small_periods():
    A = 8
    for n in range(8, 14):
        H = 3*n//4
        M = 1 << H
        seen = set()
        for x in range(1 << (n-1), 1 << n):
            c, q, _ = prefix(x, H, A)
            y = x - x % M + (-c * pow(3, -q, M)) % M
            seen.add(y)
            for _ in range(H):
                assert (x ^ y) & 1 == 0
                x, y = step(x, A), T(y)
        assert len(seen) == 1 << (n-1)
    print("canonical match and permutation for all starts of lengths 8 through 13")


def decode(y, K, Q, B):
    mod = 1 << (2*K)
    good = []
    for z in (0, 1):
        c = (-(1 << K) - pow(3, Q+z, mod)*y) % mod
        if c < 3**K and c % 9 == (5 << (K-B-2+z)) % 9:
            good.append(z)
    assert len(good) == 1
    return good[0]


def check(xs):
    A = 8
    gates = ((-1, -2),)
    X, K = compile_start(xs, gates, A, True)
    N = 2*len(cell_bits(xs, gates))
    a, _, B = schedule(len(gates), N, A)
    assert (B+1) % 6
    Q = a + (2*A+1)*(N//2) + A
    n = X.bit_length()
    H = 3*n//4
    c, q, y = prefix(X, K, A)
    assert q in (Q, Q+1)
    assert valuation(y+1) >= H-K
    M = 1 << H
    low = ((-(1 << K) - c) * pow(3, -q, M)) % M
    Y = X - X % M + low
    z = decode(Y % (1 << (2*K)), K, Q, B)
    assert z == q-Q == 1 - (xs[0] & xs[1])
    v = Y
    for i in range(K):
        v = T(v)
        assert v < Y if i+1 == K and not z else v > Y
    assert valuation(v+1) >= H-K
    v = ((v+1) >> (H-K)) * 3**(H-K) - 1
    if z:
        assert v > (Y << (n-H))
    print(f"input {xs}, n={n}, K={K}, decoder output {z}, matched H={H}")


def balanced(xs):
    A = 8
    gates = ((-1, -2),)
    a = A + len(gates)
    p = A + 3
    bits = cell_bits(xs, gates) + [0]
    N = 2*len(bits)
    S = a + 4 + N*p
    K = S + A + 6
    Q = a + (2*A+1)*(N//2) + A
    L = 4*K
    end = (1 << L) - 1 + (1 << (L+2))
    raw = symbol(A, 6) + ((end >> 1) << (A+6))
    for bit in reversed(bits):
        for z in (1-bit, bit):
            raw = (raw << p) + symbol(A+z, 3-z)
    X = ((((1 + 2*raw) << 4) - 1) << a) - 1
    c, q, y = prefix(X, K, A)
    assert q == Q and valuation(y+1) == L
    M = 1 << (2*K)
    matched = ((-(1 << K) - c)*pow(3, -Q, M)) % M
    C = (-(1 << K) - 3**Q * matched) % M
    short, rem = divmod(C - ((3**A - 2**A) << S), 3**A)
    assert C == c and not rem
    z = 1 - (xs[0] & xs[1])
    assert short % 3 == pow(2, S-3-z, 3)
    print(f"balanced input {xs}, K={K}, fixed count {q}, answer {z}")


def streaming_example(m=3):
    """Replay scans on low fields, then form the fixed-count pair intercept."""
    A = 8
    p = A+3
    gates = tuple([(-1-i, -1-m-i) for i in range(m)]
                  + [(i, i) for i in range(1, m+1)])
    d = (len(gates)+5).bit_length()
    block = 3*(2*d+2)
    a = A + len(gates)

    def encoded(x, y):
        xs = [(value >> i) & 1 for value in (x, y) for i in range(m)]
        bits = cell_bits(xs, gates) + [0]
        # Gate enumeration interleaves x and y. Move all x records first.
        wires = [bits[i:i+block] for i in range(0, len(bits), block)]
        order = wires[:2*m:2] + wires[1:2*m:2] + wires[2*m:]
        bits = [b for record in order for b in record]
        K = a + 4 + 2*p*len(bits) + A + 6
        last = (1 << (4*K))-1
        raw = symbol(A, 6) + ((last >> 1) << (A+6))
        for bit in reversed(bits):
            for z in (1-bit, bit):
                raw = (raw << p) + symbol(A+z, 3-z)
        u = 1 + 2*raw
        for _ in range(len(gates)+1):
            u, _, _ = scan(u, 4, A)
        c = 3**a - 2**a
        time = a+4
        for _ in range(2*len(bits)):
            f = (u >> (time-a-4+A)) & 15
            assert f in (5, 6)
            odd = A + (f == 5)
            c = 3**odd*c + ((3**odd-2**odd) << time)
            time += p
        c = 3**A*c + ((3**A-2**A) << time)
        return c

    strings = range(1 << m)
    table = {(x,y): encoded(x,y) for x in strings for y in [0]+[1 << j for j in range(m)]}
    checks = 0
    for x in strings:
        for other in range(x):
            i = valuation(x ^ other)
            y = 1 << i
            diff = table[x,y]-table[other,y]-table[x,0]+table[other,0]
            payload = (2*m+2*i+1)*block-1
            assert valuation(abs(diff)) == a+4+2*p*payload + A
            checks += 1
    print(f"streaming cut, {checks} pairs of distinct left inputs, all separated")


if __name__ == "__main__":
    small_periods()
    check((1, 1))
    check((0, 1))
    balanced((1, 1))
    balanced((0, 1))
    streaming_example()
