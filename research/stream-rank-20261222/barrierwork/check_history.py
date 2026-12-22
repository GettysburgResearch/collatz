"""Finite checks for History.md, using only the Python standard library."""
from fractions import Fraction
from itertools import product, combinations
from random import Random


def words(n):
    return product((0, 1), repeat=n)


def rule(x):
    return "".join(str((110 >> int(x[i:i + 3], 2)) & 1)
                   for i in range(len(x) - 2))


def check_tiles():
    A = "00110001"
    G = A + A
    H = "0011000111010001"
    J = "1111000100110001"
    assert G[6:13] == "0100110" and H[6:13] == "0111010"
    for x, y in product((A, J), repeat=2):
        w = x + y
        assert rule(rule(rule(rule(w)))) == w[6:-2]
    for p, q in product(words(2), repeat=2):
        a, b = "".join(map(str, p)), "".join(map(str, q))
        assert rule(a + G + b) == rule(a + H + b)
    for u, v in ((G + H + J, H + G + J), (G + J + H, H + J + G)):
        assert u.count("0") == v.count("0") == 27
        assert u.count("1") == v.count("1") == 21
        assert rule(u) == rule(v) and u[-2:] == v[-2:]
    return G, H, J


def check_affine(G, H, J):
    rng = Random(110254)
    for k0, k1 in product(range(1, 6), repeat=2):
        for q0, q1 in product(range(k0 + 1), range(k1 + 1)):
            a, b = Fraction(3**q0, 2**k0), Fraction(3**q1, 2**k1)
            d, e = (rng.randrange(-100, 100) for _ in range(2))

            def f(word, p=0):
                for c in word:
                    p = (a*p + d if c == "0" else b*p + e)
                return p

            l = a**10 * b**6
            m = a**9 * b**7
            v = a**8 * b**8
            r = m**3
            assert v*l == m*m and r != 1
            for w in (G+H+J, H+G+J, G+J+H, H+J+G):
                assert f(w, 1) - f(w) == r
            d0 = f(G+H+J)-f(H+G+J)
            d1 = f(G+J+H)-f(H+J+G)
            cross = f(G+H+J)-f(G+J+H)
            assert (m-l)*cross == (m-1/v)*d0 + (1-m)*d1
            if a == b:
                assert f(H)-f(G) == a**5*(a*a+a-1)*(e-d)
                assert f(J)-f(G) == a**14*(a+1)*(e-d)
                assert d0 == v*(1-l)*(f(H)-f(G))
                assert cross == (v-1)*(f(H)-f(J))


def covering(x, R):
    # An optimal partition can be taken in sorted order. Greedily extend
    # each leftmost block until the diameter threshold is exceeded.
    widths = sorted({y-z for z, y in combinations(x, 2)} | {Fraction(0)})
    for width in widths:
        blocks = []
        for y in x:
            if not blocks or y-blocks[-1][0] > width:
                blocks.append([])
            blocks[-1].append(y)
        if len(blocks) <= R:
            return width, max(map(len, blocks))
    raise AssertionError("no covering")


def check_covering():
    for r in map(Fraction, ("1/5", "1/2", "3/4", "9/8", "3/2", "7/3")):
        for R in (1, 2, 3):
            t = 2*R.bit_length()
            x = sorted(sum(b*r**j for j, b in enumerate(u)) for u in words(t))
            width, largest = covering(x, R)
            assert largest >= 2**(t//2)
            # Exact minimum over contiguous partitions with R nonempty parts.
            best = min(max(x[b-1]-x[a] for a, b in zip((0,)+cuts, cuts+(len(x),)))
                       for cuts in combinations(range(1, len(x)), R-1))
            assert best == width


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("assertions must be enabled")
    check_affine(*check_tiles())
    check_covering()
    print("Local tiles, affine identities and sample covering radii passed.")
