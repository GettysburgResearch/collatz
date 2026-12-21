"""Finite replay of the local-sum encoder and leading-bit reduction."""
from itertools import product
from pathlib import Path
import sys

sys.dont_write_bytecode = True
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "descent"))
from check_collatz_descent import A, B, R, W, G
from check_communication import run, lift


def inner_row(x, y):
    state = tuple(range(5))
    for bit, word in ((x, "1"), (y, "21122"), (x, "11"), (y, "21122")):
        for c in word:
            state = tuple(G[bit*int(c)][i] for i in state)
    return state


def local_sum(bits, party, c, m, h):
    words = ((0, "1"), (1, "21122"), (0, "11"), (1, "21122"))
    a = 0
    i = 0
    modulus = 2 << h
    for bit in bits:
        for owner, word in words:
            for char in word:
                if owner == party:
                    g = bit*int(char)
                    a += pow(c, i, modulus) * (R[g]-c*W[g])
                i += 1
    if party == 0:
        for j in range(i, m):
            a += pow(c, j, modulus) * (R[0]-c*W[0])
    return a % modulus


def check(m, full=True):
    h = 59*m
    d = m//13
    M = 1 << h
    n = 6*h
    k = n-h
    ell = n//8
    s = 0
    while 3**s < (4*M << ell):
        s += 1
    assert 4*s <= k
    c = (B*pow(A, -1, 2*M)) % (2*M)
    xs = list(product((0, 1), repeat=d))
    left = {x: local_sum(x, 0, c, m, h) for x in xs}
    right = {y: local_sum(y, 1, c, m, h) for y in xs}
    assert len(set(left.values())) == len(xs)
    assert len(set(right.values())) == len(xs)
    checked = 0
    for i, x in enumerate(xs):
        for j, y in enumerate(xs):
            if not full and (i+j) % len(xs) != 2:
                continue
            want = sum(a*b for a, b in zip(x, y)) % 2
            r, z = left[x], right[y]
            assert run(r+z, h)[0] % 2 == want
            q = M//2 + (pow(3, -s, M//2)*z) % (M//2)
            msg, rem = divmod((3**s*q-z) % (2*M), M//2)
            assert rem == 0 and 0 <= msg < 4
            v = (r - msg*(M//2)) % (2*M)
            if v % 3 == 0:
                v += 2*M
            a = lift(v, s, k)
            X = a + (q << k)
            assert X.bit_length() == n and a < 1 << (k-ell)
            assert run(X, n)[0] % 2 == want
            checked += 1
    print("letters", m, "dimension", d, "input bits", n, "checks", checked)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    for x, y in product((0, 1), repeat=2):
        assert inner_row(x, y) == ((1, 0, 3, 2, 4) if x and y else tuple(range(5)))
    check(13)
    check(27)
    check(39, full=False)
