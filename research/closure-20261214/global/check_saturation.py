"""Exact finite tests of SATURATION. Uses Python 3.10+."""
from fractions import Fraction as F

from check_compact import unit_step
from check_intervals import decode, legal, step


def merger(x, H, L):
    words = []
    common = set()
    for h in range(H+1):
        z = 3**h*x-1
        bits = ()
        for _ in range(L):
            bits = (z % 2,)+bits
            z = step(z)
        b, a, _ = legal(bits)
        q = sum(bits)
        p = b-a
        assert z == p+F(3**(q+h)*x, 2**L)
        common.add((z, q+h, p))
        words.append(bits)
    assert len(set(words)) == H+1 and len(common) == 1
    return words, common.pop()[2]


def instance():
    # An actual merger at L=3H. This finite example makes no claim
    # that the general constant K in LINEAR can be taken that small.
    H = 7
    n = L = 3*H
    i = 2**n
    words, p = merger(474371, H, L)
    P = 59*n
    pre = (0,)*(32*n)
    A = F(1, i**32)
    saved = []
    for h, w in enumerate(words):
        q = sum(w)
        b, a, addr = legal(w+(1,)*(P-q))
        assert p == b-a
        assert (p.numerator-addr*p.denominator) % 3**P == 0
        if h:
            U, r = A*legal(w)[1], 0
            while U < 1:
                r += 1
                U *= F(3, 2)
            assert U < F(3, 2) and 1 <= r < P-q
            high = pre+w+(1,)*r
            assert legal(high)[:2] == (A*p+U, U)
            saved.append(high)

    w = words[0]
    q = sum(w)
    D = A*legal(w)[1]*F(3, 2)**(P-q)
    assert i <= D < i**3
    z, B, tail = -1, 0, ()
    while 2**B < D*(i+1)**32:
        e, z = unit_step(z, 2)
        B += e-1
        tail += (0,)*(e-1)+(1,)
    l = sum(tail)
    assert 8*n <= l <= 35*n
    low = pre+w+(1,)*(P-q-l)+tail
    b, a, addr = legal(low)
    assert sum(low) == P
    assert F(1, 16) <= a*(i+1)**32 <= 1
    assert b <= A*F(3, 2)**L+2*D*F(3, 2)**(-l)
    assert len({u[:len(pre)+L] for u in saved+[low]}) == H+1

    y = addr+3**P
    if not y % 2:
        y += 3**P
    assert 3**P < y < 3**(P+1) and y % 3
    for high in saved:
        b, a, _ = legal(high)
        assert F(19, 20) < b < F(31, 20)
        u = (y-b)/a
        assert u.denominator == 1 and u % 3
        decode(high, y)
    print(f"{H+1} words of length {L} at p={p}")
    print(f"{H} selected branches and a continuation at one {P}-trit address")


if __name__ == "__main__":
    instance()
