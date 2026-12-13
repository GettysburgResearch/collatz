"""Finite checks of the local inequalities in CROSSINGS.md."""
from fractions import Fraction


def step(x):
    y = 3*x + 1
    d = y & -y
    return y // d, d.bit_length() - 1


def main():
    reversals = 0
    sharp = 0
    for x in range(1, 100, 2):
        u, a = step(x)
        assert 2**a * u == 3*x+1 and u % 2
        for k in range(-8, 10):
            z = Fraction(2)**k
            # Cover every possible reversal Y for these X and k,
            # and include both sides of the upper comparison.
            for y in range(max(1, int(z*x)-3), int(z*(3*x+1)/3)+5):
                if y % 2 == 0:
                    continue
                v, b = step(y)
                crossing = y > z*x and v < Fraction(2)**(k+a-b) * u
                s = y - z*x
                assert crossing == (0 < 3*s < z-1)
                if not crossing:
                    continue
                reversals += 1
                assert k >= 3 and s.denominator == 1 and s % 2
                if k == 3:
                    assert s == 1 and v == 6*x+1 and step(v)[0] == 9*x+2
                    sharp += 1
                else:
                    assert y >= 16*x+1
    assert sharp == 50
    print(f"{reversals} strict reversals, {sharp} cases at k=3")


if __name__ == "__main__":
    main()
