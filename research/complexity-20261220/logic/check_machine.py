"""Bounded replay for MACHINE.md. Python 3.10+, standard library only."""
from itertools import product

RESET, WRITE, READ, VALUE = range(4)


def valuation(n):
    assert n > 0
    return (n & -n).bit_length() - 1


def swap(h):
    # Pair (bit 2j, bit 2j+1) -> (bit 2j, XOR) from the low end.
    n = h.bit_length()
    mask = ((1 << (n + (n & 1))) - 1) // 3
    return h ^ ((h & mask) << 1)


def scan(u, b, reverse=False):
    """Return transformed low bits, boundary, old suffix and final AND."""
    assert u & 1 and b > 0
    if b == 1:
        return 1, 1, u >> 1, 1
    p = valuation(u + 1) + 2  # skip 1...10 and a header bit
    z = u
    w = r = 0
    acc = 1
    while (u >> p) & 1:
        op = (u >> (p + 1)) & 3
        code = (u >> (p + 3)) & 1
        flip = (0, w, r, w & (1 - acc))[op]
        bit = code ^ (flip if reverse else 0)
        z ^= flip << (p + 3)
        if op == RESET:
            w = r = 1
        elif op == WRITE:
            w &= bit
        elif op == READ:
            r &= bit
        elif r:
            acc &= bit
        p += 4
    p += 1
    return z % (1 << p), p, u >> p, acc


def update(u, b, terminal, A, reverse=False):
    m, sign = (3**A, 1) if terminal else (3, -1)
    z, p, h, acc = scan(u, b, reverse)
    H = 1 << p
    t = u % H if reverse else z
    q = ((-sign * pow(2, -b, m) - t) * pow(H, -1, m)) % m
    if reverse:
        assert h % m == q
        h //= m
    if terminal and not acc:
        h = swap(h)
    if not reverse:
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
        assert rem == 0
    return (y << a) - 1


def T(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def step(x, A):
    return T(permute(x, A))


def select(g, A):
    # Extra dates have no writes and do not change the result.
    for s in range(5):
        a = g + s + A
        Q = 3**a
        P = 1 << Q.bit_length()
        if 7 * P <= 10 * Q and 20 * Q <= 19 * P:
            b = Q.bit_length() - a
            if b >= 2:
                break
    else:
        raise AssertionError("length selection")
    g += s
    Q = 3**g
    h = 256 if 5 * Q <= 4 << Q.bit_length() else 384
    if (Q * h).bit_length() % 2 == 0:
        h *= 2
    assert (Q * h).bit_length() % 2 == 1
    assert (Q * h).bit_length() == (Q * (h + 1) - 1).bit_length()
    return g, a, b, h


def compile_start(xs, gates, A):
    """Sources use negative numbers -1, -2, ... for inputs and 1,2,... for gates."""
    assert A >= 2 and gates
    g, a, b, h = select(len(gates), A)
    wires = []
    for target, gate in enumerate(gates, 1):
        for src in gate:
            assert src < target and src
            wires.append((max(0, src), target, xs[-1-src] if src < 0 else 0))
    wires.append((len(gates), g + 1, 0))
    wires.sort(key=lambda wire: wire[0])
    d = (g + 1).bit_length()
    tape, pos = 0, 1

    def emit(op, bit):
        nonlocal tape, pos
        tape |= (1 + 2 * op + 8 * bit) << pos
        pos += 4

    for source, target, datum in wires:
        emit(RESET, 0)
        for op, time in ((WRITE, source), (READ, target)):
            for j in range(d):
                emit(op, (-time >> j) & 1)
        emit(VALUE, datum)
    pos += 1
    v = tape + (h << pos)
    M = 1 + v.bit_length()
    L = A + 2 * (2*A + 8) * (A + M) + 2
    u = ((1 + 2*v) << L) - 1
    x = (((u << b) - 1) << a) - 1
    assert x.bit_length() == a + b + L + M
    return x, a, b, L, M


def answer(xs, gates):
    vals = {-i: z for i, z in enumerate(xs, 1)}
    for j, (a, b) in enumerate(gates, 1):
        vals[j] = 1 - (vals[a] & vals[b])
    return vals[len(gates)]


def replay(xs, gates, A):
    yes = answer(xs, gates)
    X, a, b, L, M = compile_start(xs, gates, A)
    x = X
    for j in range(a):
        assert x & 1
        if j == a-A:
            y = (x + 1) >> A
            u = (y + 1) >> b
            _, _, h, ballot = scan(u, b)
            assert ballot == yes
            assert 2*swap(h) >= 3*h
        z = permute(x, A)
        assert permute(z, A, True) == x
        x = T(z)
        assert x > X
    assert valuation(x) == b
    for j in range(b):
        x = step(x, A)
        assert (x < X) == (j + 1 == b and yes)
    assert valuation(x + 1) == L
    if yes:
        return 1
    for _ in range(L + M):
        x = step(x, A)
        assert x > X
    return 0


def checks():
    for A in (2, 3, 5):
        for x in range(1, 2**14):
            y = permute(x, A)
            assert y > 0 and permute(y, A, True) == x
            assert permute(permute(x, A, True), A) == x
            assert valuation(x+1) == valuation(y+1)
            assert x <= step(x, A) << (2*A+8) and step(x, A) <= 1024*x
            assert (step(x, A)-T(x)) % (3 << A) == 0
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
    for A in range(2, 7):
        for g in range(1, 301):
            select(g, A)
    for n in range(1, 256):
        assert swap(swap(n)) == n and n <= 3*swap(n) <= 9*n
    print("length and suffix selection for 1500 parameter pairs")
    circuits = [
        ((-1, -2),),
        ((-1, -2), (1, -1), (1, -2), (2, 3)),
        ((-1, -1), (-2, -2), (1, 2), (3, -3), (4, 4)),
        ((-1, -2), (-3, -4), (1, 2), (1, 3), (3, 4), (2, 5)),
    ]
    yes = total = 0
    for A in (2, 4, 7):
        for gates in circuits:
            n = -min(min(pair) for pair in gates)
            for xs in product((0, 1), repeat=n):
                result = replay(xs, gates, A)
                total += 1
                yes += result
    print(f"{total} circuit launches, {yes} YES, {total-yes} NO")
    print("all NO runs direct through deadline")
    print("all YES runs direct through the first descent")


if __name__ == "__main__":
    checks()
