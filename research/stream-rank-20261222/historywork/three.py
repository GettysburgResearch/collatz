"""Exact finite three-slot computation. Run with assertions enabled."""
from fractions import Fraction
from itertools import product

from replay import run, wrappers


def step_record(record, amount, scale, length):
    y, e = record
    assert e >= scale
    z, q = run(y + 3**(e-scale)*amount, length)
    return z, q+e


def residue(r, length):
    m = 1 << length
    return r.numerator * pow(r.denominator, -1, m) % m


def main():
    if not __debug__:
        raise RuntimeError("Assertions required")
    start = [(0, 0), (0, 2), (0, 4)]
    after1 = [(2, 65), (1, 61), (1235, 76)]
    after2 = [(2, 110), (2, 116), (2, 115)]
    last = [(206, 132), (206, 132), (205, 132)]
    for a, b, c in product(range(2), repeat=3):
        first, second = 459932 + a + 2*b, 3078 - 3008*c
        assert int(run(first, 2)[1] == 2) == a*b
        u = (Fraction(first) + Fraction(second << 129, 3**61)
             + Fraction(1777 << 227, 3**110))
        for i in range(3):
            j = (1-i if i < 2 and a*b else i)
            k = (3-j if j > 0 and c else j)
            assert step_record(start[i], first, 0, 129) == after1[j]
            assert step_record(after1[j], second, 61, 98) == after2[k]
            assert step_record(after2[k], 1777, 110, 38) == last[k]
            y, exp = last[k]
            # Direct ordinary lifts, including free terminal information.
            for high in (0, 1, 137):
                v = u + (high << 265)
                x = residue(3**(2*i)*v, 265+12) + (1 << (265+12))
                value, q = run(x, 265)
                assert q + 2*i == exp
                assert (value - y - 3**exp*high) % 4096 == 0
        # Specialize the lift at slot zero. Row substitution in wrappers
        # needs only a residue to sufficient precision for both deadlines.
        assert run(residue(u, 265+24), 265)[1] == 132
        rows = [(265, 132, residue(u, 265 + 8*267), 206)]
        wrappers(rows, a*b*c)
    print("Three slots, 24 labeled paths, 72 lifted paths and 16 deadline decisions passed")


if __name__ == "__main__":
    main()
