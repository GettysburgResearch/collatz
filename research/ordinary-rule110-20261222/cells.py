"""Ordinary shortcut Collatz, exact block data. Run with Python >=3.10."""
from itertools import product


def run(n, steps):
    q = 0
    for _ in range(steps):
        e = n % 2
        q += e
        n = ((1 + 2*e)*n + e) // 2
    return n, q


def rule(a, b, c):
    return (110 >> (4*a + 2*b + c)) & 1


def score(a, b, c):
    return a + 2*b + 2*c


def seed(rows, target, bits):
    """Unroll (k,q,input_anchor,output_anchor) in reverse at fixed precision."""
    for k, q, x, y in reversed(rows):
        mod = 1 << bits
        target = x + (((target-y)*pow(3, -q, mod) % mod) << k)
        bits += k
    return target % (1 << bits) + (1 << bits)


def atom(s):
    return (8, 3, 181-s, 20)


def pair(s, t):
    return [atom(s), (26, 19, 61865968, 1071459791), atom(t)]


# anchor, number of steps, odd count, base result, function
JOINS = {
    "AND": (2483, 13, 5, 74, lambda u, v: u & v),
    "OR": (944, 13, 5, 29, lambda u, v: u | v),
    "XOR": (53452, 17, 7, 893, lambda u, v: u ^ v),
    "AND-NOT": (38, 14, 6, 2, lambda u, v: u & (1-v)),
    "NOT-AND": (15280, 15, 6, 341, lambda u, v: (1-u) & v),
}


def check():
    assert __debug__
    assert [run(x, 8) for x in range(176,182)] == [
        (20,3), (19,3), (19,3), (19,3), (20,3), (20,3)]
    for b in (0, 1):
        assert run(61865968-b,26) == (1071459791-256*b,19)
    for u, v in product(range(2), repeat=2):
        for x, k, q, y, f in JOINS.values():
            assert run(x-27*u-v,k) == (y-f(u,v),q)
        assert run(20412-27*u-v,16) == (2044-2*u+v+8*u*v,8)
    for bits in product(range(2), repeat=6):
        s, t = score(*bits[:3]), score(*bits[3:])
        u, v = rule(*bits[:3]), rule(*bits[3:])
        assert u == int(2 <= s <= 4)
        a = 265823237115827381-s+433593905062084608*t
        assert (a-seed(pair(s,t), 20412, 18)) % 2**60 == 0
        b, q = run(a,58)
        assert (b%4,q) == (2*u+v,33)
        for x, k, q, y, f in JOINS.values():
            a = seed(pair(s,t),x,k+9)
            m, r = run(a,42)
            assert (m % (1 << (k+9)),r) == (x-27*u-v,25)
            b, r = run(a,42+k)
            assert (b%512,r) == ((y-f(u,v))%512,25+q)
    print("64 six-bit assignments, two outputs and five exact joins passed")


if __name__ == "__main__":
    check()
