"""Exact arithmetic constants for Raw.md. Also run check_records.cpp."""
from fractions import Fraction as F


def check():
    M = 1 << 26
    law = {(1, F(1)): F(1)}
    for i in range(2, 23):
        nxt = {}
        for (q, h), mass in law.items():
            for r in (q, q+1):
                key = (r, min(h, F(3**r, 2**i)))
                nxt[key] = nxt.get(key, 0) + mass/2
        law = nxt
    assert sum(law.values()) == 1
    assert sum(h*p for (_, h), p in law.items()) < F(158, 1000)
    assert sum(h*h*p for (_, h), p in law.items()) < F(91, 1000)
    b = F(1001, 1000)
    assert (1 + F(1, 3*M))**22 < b
    assert F(101, 300)*(b*F(158, 2000) + b*b*2**21*F(91, 1000*M)) < F(28, 1000)
    assert (3*M+1)**500 < 2**793 * M**500
    a = F(7, 4)
    assert (a-F(793, 500))/(a-1) > F(218, 1000)
    z = F(18, 25)
    assert 1 < (2-z)**4 * z**3
    assert z < ((F(1, 2)-F(14, 100))*(4-2*z))**4
    assert (F(218, 1000)*F(14, 100)-F(28, 1000))/2 > F(1, 1000)
    print("record density, errors and crossing constants pass")


if __name__ == '__main__':
    check()
