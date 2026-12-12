"""Finite partition and period checks for TOWERS.md."""
from fractions import Fraction


def compare(x, c, k, t):
    active, endpoint = set(), []
    for i in range(k+1):
        value = c + 3**i*x
        g, a = i, c
        for step in range(t):
            assert value.denominator % 2
            bit = value.numerator % 2
            value = (3**bit*value + bit)/2
            g += bit
            a = 3**bit*a + (bit << step)
        assert 2**t*value == 3**g*x+a
        assert abs(a) <= (abs(c)+1)*3**t
        active.add((g, a))
        endpoint.append(value)
    assert len(set(endpoint)) <= len(active)
    if abs(x) > 2*(abs(c)+1)*3**t or abs(x)*3**(k+t) < 1:
        assert len(set(endpoint)) == len(active)
    return endpoint


def period(m, u):
    h = (m & -m).bit_length()+2
    p = 2**(u-h+1)
    for d in (-1, 1):
        residues = {m * pow(3, d*i, 2**u) % (2**u) for i in range(p)}
        assert len(residues) == p
        assert {x % (2**h) for x in residues} == {m % 2**h, 3*m % 2**h}
        assert m * pow(3, p, 2**u) % 2**u == m % 2**u


if __name__ == "__main__":
    for m in range(1, 15):
        for depth in range(7, 15):
            period(m, depth)
    trials = 0
    for c in (-1, 0, 1, 8):
        for k in (1, 2, 6):
            for t in (3, 6, 11, 16):
                for i in (0, 1, 20, 50, 99, 200, 260):
                    for x in (Fraction(7*3**i), Fraction(7, 3**(i+k))):
                        compare(x, c, k, t)
                        trials += 1
    case = compare(Fraction(3**19), 0, 4, 16)
    assert case == [116357384, 116357384, 349072151, 3141649355, 116357384]
    print("partition tests", trials, "interior miss", list(map(int, case)))
