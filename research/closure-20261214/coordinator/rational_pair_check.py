"""Finite identities for RATIONAL_PAIR and REAL_BLOCK. No asymptotic claims."""
from fractions import Fraction
from itertools import product


def trace(x, n):
    b = []
    for _ in range(n):
        bit = x.numerator % 2
        b.append(bit)
        x = (3**bit*x + bit)/2
        assert x.denominator % 2 == 1
    return tuple(b), x


def word(w):
    c = q = 0
    for bit in w:
        c = 2*c + 3**q * bit
        q += bit
    return c, q


def test_grids():
    rows = 0
    for q in range(1, 7):
        for n in range(1, 10):
            d = 3**q
            lift = pow(d, -1, 2**n)
            seen = {}
            for z in range(-d, d+1):
                v = Fraction(z, d)
                bits, y = trace(v, n)
                lifted, y1 = trace(Fraction(lift*z), n)
                assert bits == lifted
                c, g = word(bits[::-1])
                assert y*2**n - v*3**g == c == y1*2**n - lift*z*3**g
                if g < q:
                    u = z % 3**(q-g)
                    assert seen.setdefault((g, y), u) == u
                for k in range(min(g+1, q)):
                    D = 3**(q-k)
                    b = Fraction((z * pow(2, -n, D)) % D, D)
                    assert (y - b*3**(g-k)).denominator == 1
                    rows += 1
    return rows


def test_fibres():
    terms = 0
    for x in (1, 2, 3, 5, 7, 11, 27):
        seen = set()
        for n in range(8):
            for v in product((0, 1), repeat=n):
                c, q = word(v)
                l = 2**n * x - c
                if l <= 0:
                    continue
                assert (l, q) not in seen
                seen.add((l, q))
                assert trace(Fraction(l, 3**q), n) == (v[::-1], x)
                for b in range(5):
                    for u in product((0, 1), repeat=b):
                        t, r = word(u)
                        C, G = word(v + u)
                        assert G == q+r
                        W = Fraction(3**G, 2**b)
                        theta = Fraction(t*3**q, 2**b)
                        assert (l-theta)/W == Fraction(2**(n+b)*x-C, 3**G)
                        assert 1/(2**b * W) == Fraction(1, 3**G)
                        terms += 1
    return terms


if __name__ == "__main__":
    print("rational grid offsets", test_grids(), "inverse weights", test_fibres())

