"""Finite cut phases and frequency arithmetic in JOINT_POWER."""

from fractions import Fraction as F
from itertools import product, combinations

from check_packets import dyadic, intercept, trit_fraction


def nearest(x):
    return (x+F(1, 2)).__floor__()


def cut_check(w):
    n = len(w)
    r, q = intercept(w[::-1])
    d = 2**n*r
    assert d.denominator == 1
    x = F(3*q+n+1, 2**n+3)
    selected = []
    for l in range(2, n, 2):
        a = (2**l*x).__floor__()
        y = 2**l*x-a
        pre, j = intercept(w[:l][::-1])
        suf, k = intercept(w[l:][::-1])
        assert j+k == q
        u = nearest(3**k*y)
        v = -3**q*a - 3**j*u
        phase = dyadic(-v*pre/3**j)
        error = (3**k*y-u)*pre
        suffix = 2**(n-l)*suf*y
        assert (phase+error+suffix-d*x) % 1 == 0
        selected.append(abs(3**k*y-u) <= F(1, 4))
    raw = sum((-1)**i*sum(int(all(c)) for c in combinations(selected, i))
              for i in range(len(selected)+1))
    assert raw == int(not any(selected))


def common_frequency():
    q = 7
    y = F(2, 9)+F(1, 3**20)
    js = range(1, 6)
    values = {3**j*nearest(3**(q-j)*y) for j in js}
    assert len(values) == 1
    for l in range(1, 10):
        shifts = {(-3**q*a-min(values)) % 2**l for a in range(2**l)}
        assert len(shifts) == 2**l


def tiling():
    for k in range(6):
        for n in range(1, 11):
            m = 3**k
            trits = {F((v*pow(2, -n, m)) % m, m) for v in range(m)}
            assert sorted(trits) == [F(v, m) for v in range(m)]
            for v in range(m):
                s = F(19, 13)
                x = F((v*pow(2, -n, m)) % m, m)+s/2**n
                for d in (0, 1, 2, 35):
                    raw = s*d/2**n + F((v*d*pow(2, -n, m)) % m, m)
                    assert (raw-d*x) % 1 == 0


def packet_check():
    for n in range(1, 11):
        for k in range(1, n+1):
            for m in (-5, 7):
                u = F(1, 7)
                z = F(2**n*m, 3**k)
                s = -z+u
                assert (s/2**n+trit_fraction(z/2**n)-u/2**n) % 1 == 0
                for q in range(n+1):
                    assert F(3**q, 2**n)*s == -F(3)**(q-k)*m + F(3**q, 2**n)*u
                    assert trit_fraction(F(3**q, 2**n)*z) == trit_fraction(F(3)**(q-k)*m)


def main():
    for n in range(1, 9):
        for w in product((0, 1), repeat=n):
            cut_check(w)
    common_frequency()
    tiling()
    packet_check()
    print("checked cut phases through 8 bits, common frequencies, trit tiling and packet centers")


if __name__ == "__main__":
    main()

