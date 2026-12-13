"""Two exact enumerations in RIGHT (5)-(6). No floating point."""
from fractions import Fraction
from itertools import combinations


def words(j):
    out = set()
    for t in range(j, 3*j + 1):
        q = 1 << t
        u = pow(3**j, -1, q)
        for pos in combinations(range(1, t), j - 1):
            c = 1
            for i in pos:
                c = 3*c + (1 << i)
            y = (-u*c) % q
            assert y % 2
            if y <= 1 << j:
                assert (t, y) not in out
                out.add((t, y))
    return out


def direct(j):
    out = set()
    for y in range(1, 1 << j, 2):
        x = y
        t = 0
        for i in range(j):
            z = 3*x + 1
            g = (z & -z).bit_length() - 1
            if i == j - 1:
                out.update((t+h, y) for h in range(1, g+1))
            t += g
            x = z >> g
        assert t <= 3*j
    return out


def probe(pairs, den):
    return sum(Fraction(den**2, (den*y+(1 << t))**2) for t, y in pairs)


if __name__ == "__main__":
    for j in range(1, 9):
        p, q = words(j), direct(j)
        assert p == q
        for d in (3**j, 1 << (7*j//4)):
            assert probe(p, d) == probe(q, d)
        print(j, len(p), "terms per sum")
