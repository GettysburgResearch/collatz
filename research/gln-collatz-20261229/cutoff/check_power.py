"""Check the exact reductions in PowerGrid and PowerClock at small scales."""
from fractions import Fraction
from math import comb

from check_lifts import advance, odd_returns


def fractional_part(p, d, n, g):
    D = 3**(d-g)
    return Fraction(pow(2, -n, D)*p % D, D)


def grid_check():
    seen = labels = 0
    d, m = 9, 3
    Q = 3**d
    for s in range(-63, 701):
        p = pow(2, s, Q)
        x = Fraction(p, Q)
        for n in range(10):
            y, g = advance(x, n)
            if g >= d:
                continue
            R = fractional_part(p, d, n, g)
            assert y % 1 == R
            for e in range(d-g):
                assert fractional_part(p, d, n, g+e) == (3**e*R) % 1
            for L in (2, 3, 7):
                T = fractional_part(p, d, n+L, g)
                k = int(2**L*T)
                assert (2**L*T) % 1 == R
                assert (R+k).numerator % (1 << L) == 0
                w = (-k) % (1 << L)
                for c in (-3, 0, 1):
                    out, b = advance(R+c, L)
                    assert advance(w+c, L)[1] == b
                    if g+b < d:
                        assert out % 1 == fractional_part(p, d, n+L, g+b)
                    labels += 1
            seen += 1
        y, t = odd_returns(x, d-m)
        assert advance(x, t)[1] == d-m
        assert advance(x, t+1)[1] == d-m+1
        assert (int(y*3**m)*2**t-p) % 3**m == 0
    print("grid points", seen, "affine updates", labels)


def arithmetic():
    rows = 0
    for M in range(2, 7):
        for j in range(1, 6):
            for e in range(1, M):
                q = M*j+e
                Q = 3**q
                base = pow(2, 2*3**(M-1), Q)
                c = (base-1)//3**M
                assert c % 3
                y = []
                for u in range(80):
                    v = sum(comb(u, i)*(3**M*c)**i for i in range(j+1))
                    y.append(v % Q)
                    assert v % Q == pow(base, u, Q)
                for _ in range(j):
                    y = [(b-a) % Q for a, b in zip(y, y[1:])]
                assert set(y) == {pow(c*3**M, j, Q)}
                assert y[0] % 3**(q-e) == 0
                assert y[0] % 3**(q-e+1)
                rows += 1
    print("phase rows and final differences", rows)


if __name__ == "__main__":
    grid_check()
    arithmetic()
