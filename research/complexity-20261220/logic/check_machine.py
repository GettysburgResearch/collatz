"""Bounded checks of the finite-state coding construction. Python 3.10+."""
from argparse import ArgumentParser
from itertools import product

RESET, WRITE, READ, VALUE = range(4)


def valuation(n):
    assert n > 0
    return (n & -n).bit_length() - 1


def ones(z, p):
    """Read through the next zero starting at bit p."""
    return p + valuation((z >> p) + 1) + 1


def scan(u, b, A, reverse=False):
    """Return the changed low bits, the cut and the unchanged high part."""
    assert u & 1 and b > 0
    if b == 1:
        return 1, 1, u >> 1
    if b >= 5:
        p = valuation(u + 1) + 2
        return u % (1 << p), p, u >> p
    p = 1
    z = u
    i = op = flip = w = r = 0
    acc = 1
    while True:
        lead = valuation((u >> p) + 1)
        if lead < A - 1:
            p += lead + 1
            break
        p += A - 1
        nibble = (u >> p) & 15
        if i % 2 == 0:
            flip = 0
            if b == 4 and i == 4:
                flip = (0, w, r, w & (1 - acc))[op]
        z ^= (3 * flip) << p
        p += 4
        if nibble in (13, 14):
            cut = ones(u, p)
            p = ones(u, cut) + 1 if cut - p >= 3 else cut
            break
        if nibble not in (5, 6):
            break
        bit = (nibble & 1) ^ (flip if reverse else 0)
        if i == 0:
            op = bit
        elif i == 2:
            op += 2 * bit
        elif i == 4:
            if op == RESET:
                w = r = 1
            elif op == WRITE:
                w &= bit
            elif op == READ:
                r &= bit
            elif r:
                acc &= bit
        i = (i + 1) % 6
    H = 1 << p
    assert 32 * min(u % H, z % H) >= H
    return z % H, p, u >> p


def update(u, b, terminal, A, reverse=False):
    m, sign = (3**A, 1) if terminal else (3, -1)
    z, p, h = scan(u, b, A, reverse)
    H = 1 << p
    t = u % H if reverse else z
    q = ((-sign * pow(2, -b, m) - t) * pow(H, -1, m)) % m
    if reverse:
        assert h % m == q
        h //= m
    else:
        h = m * h + q
    return z + H * h


def permute(x, A, reverse=False):
    if x % 2 == 0:
        return x
    a = valuation(x + 1)
    if a < A:
        return x
    y = (x + 1) >> a
    terminal = a == A
    m, sign = (3**A, 1) if terminal else (3, -1)
    if reverse:
        v = m * y - sign
        b = valuation(v)
        u = update(v >> b, b, terminal, A, True)
        y = (u << b) - 1
    else:
        b = valuation(y + 1)
        F = update((y + 1) >> b, b, terminal, A)
        y, rem = divmod((F << b) + sign, m)
        assert not rem
    return (y << a) - 1


def T(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def step(x, A):
    return T(permute(x, A))


def symbol(a, b):
    return (1 << (a-1)) - 1 + (((1 << (b-1)) - 1) << a)


def cell_bits(xs, gates):
    """Wires in source order, followed by the output wire."""
    g0 = len(gates)
    d = (g0 + 5).bit_length()
    cells = []
    wires = []
    for target, gate in enumerate(gates, 1):
        for src in gate:
            assert src and src < target
            wires.append((max(0, src), target, xs[-1-src] if src < 0 else 0))
    wires.sort(key=lambda wire: wire[0])
    wires.append((g0, 0, 0))  # output wire never read
    for source, target, datum in wires:
        cells.append((RESET, 0))
        for op, time in ((WRITE, source), (READ, target)):
            for j in range(d):
                cells.append((op, (-time >> j) & 1))
        cells.append((VALUE, datum))
    assert cells[-1] == (VALUE, 0)
    bits = [z for op, bit in cells for z in (op & 1, op >> 1, bit)]
    return bits[:-1]


def schedule(g0, N, A):
    p = A + 3
    for g in range(g0, g0 + 5):
        a = A + g
        Q = a + (2*A+1) * (N//2) + A
        P = 3**Q
        K = P.bit_length()
        if (7 << K) <= 10*P and 20*P <= (19 << K):
            B = K - (a + 4 + N*p + A)
            assert B >= 6
            if (B + 1) % 6:  # optional separation in PAIRING.md
                return a, K, B
    raise AssertionError("no schedule")


def compile_start(xs, gates, A, descent):
    bits = cell_bits(xs, gates)
    p = A + 3
    N = 2 * len(bits)
    raw = 0
    for j, z in enumerate(bits):
        for i, d in enumerate((z, 1-z)):
            raw |= symbol(A+d, 3-d) << ((2*j+i)*p)
    if descent:
        a, K, B = schedule(len(gates), N, A)
        C = 2*A + 8
        L = A + 2*C*(A+K+3) + 2
        end = (1 << L) - 1 + (1 << (L+2+K))
        last = symbol(A, B) + ((end >> 1) << (A+B))
        n = K + L + K + 3
    else:
        a = A + len(gates)
        last = (1 << (A-1)) - 1
        n = a + 4 + N*p + A
        K = n
    u = 1 + 2 * (raw + (last << (N*p)))
    X = (((u << 4) - 1) << a) - 1
    assert X.bit_length() == n
    return X, K


def answer(xs, gates):
    vals = {-i: z for i, z in enumerate(xs, 1)}
    for j, (a, b) in enumerate(gates, 1):
        vals[j] = 1 - (vals[a] & vals[b])
    return vals[len(gates)]


def replay(xs, gates, A, descent):
    z = answer(xs, gates)
    X, K = compile_start(xs, gates, A, descent)
    x = X
    for j in range(K):
        if x & 1 and valuation(x+1) >= A:
            y = permute(x, A)
            assert permute(y, A, True) == x
            if descent:
                assert abs(T(y) - T(x)) << K <= 4*x
            x = T(y)
        else:
            x = T(x)
        if descent:
            assert (x < X if j+1 == K and not z else x > X)
    if not descent:
        assert x & 1 == z
        return z
    if not z:
        return 1
    L = valuation(x+1)
    assert L == A + 2*(2*A+8)*(A+K+3) + 2
    assert valuation(((x+1) >> L) + 1) == 1
    remaining = X.bit_length() - K
    # Batch exactly the long regular run y -> 3y+6.
    y = (x + 1) >> L
    y = (y + 3) * 3**(L - A) - 3
    x = (y << A) - 1
    remaining -= L - A
    assert x > X
    for _ in range(remaining):
        x = step(x, A)
        assert x > X
    return 0


def checks(full):
    for A in (8, 9, 12):
        for x in range(1, 2**14):
            y = permute(x, A)
            assert y > 0 and permute(y, A, True) == x
            assert permute(permute(x, A, True), A) == x
            assert valuation(x+1) == valuation(y+1)
            assert x <= step(x, A) << (2*A+8) and step(x, A) <= 1024*x
            assert (step(x, A) - T(x)) % (3 << A) == 0
            k = (x * 37) % 16
            assert valuation(abs(permute(x + (1 << k), A) - y)) == k
        for j in range(1, 13):
            seen = set()
            for x in range(1, (1 << j) + 1):
                u, z = x, 0
                for i in range(j):
                    z |= (u & 1) << i
                    u = step(u, A)
                seen.add(z)
            assert len(seen) == 1 << j
    print("3 thresholds, all 16383 positive starts each, both inverse directions")
    print("parity permutations on complete periods through length 12")
    for A in (8, 9, 12):
        for b in range(1, 7):
            for terminal in (False, True):
                for nibble in range(16):
                    # Put the tested nibble in a value position with flip set.
                    prefix = [0, 1, 0, 1, 0, 1, 1, 0, 0, 1]
                    raw = (1 << (A-1)) - 1 + ((nibble + 16*53) << (A-1))
                    for z in reversed(prefix):
                        raw = symbol(A+z, 3-z) + (raw << (A+3))
                    u = 1 + 2*raw
                    F = update(u, b, terminal, A)
                    assert update(F, b, terminal, A, True) == u
                    for k in range(1, u.bit_length()+2):
                        F2 = update(u ^ (1 << k), b, terminal, A)
                        assert valuation(abs(F-F2)) == k
    print("all 16 nibble values at a programmed payload, 36 parameter triples")
    for A in range(8, 12):
        for g in range(1, 101):
            schedule(g, 2+6*g, A)
    circuits = [
        ((-1, -2),),
        ((-1, -2), (1, -1), (1, -2), (2, 3)),
        ((-1, -1), (-2, -2), (1, 2), (3, -3), (4, 4)),
        ((-1, -2), (-3, -4), (1, 2), (1, 3), (3, 4), (2, 5)),
    ]
    for descent in (False, True):
        yes = total = 0
        for A in ((8, 9, 12) if not descent else (8,)):
            size = 1 if descent else (len(circuits) if full else (2 if A == 8 else 1))
            for gates in circuits[:size]:
                n = -min(min(pair) for pair in gates)
                for xs in product((0, 1), repeat=n):
                    yes += replay(xs, gates, A, descent)
                    total += 1
        print("descent" if descent else "parity", total, "launches,", yes, "YES")
    print("NO descent runs batch the regular reserve and iterate the remainder")


if __name__ == "__main__":
    parser = ArgumentParser()
    parser.add_argument("--full", action="store_true", help="run all 96 parity launches")
    checks(parser.parse_args().full)
