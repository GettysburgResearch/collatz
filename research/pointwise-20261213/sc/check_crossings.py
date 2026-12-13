"""Finite checks of the local inequalities in CROSSINGS.md."""
from fractions import Fraction


def step(x):
    y = 3*x + 1
    d = y & -y
    return y // d, d.bit_length() - 1


def main():
    reversals = 0
    sharp = 0
    ties = 0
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
                    if x % 3 and y % 3:
                        assert x % 3 == 2
                        if x % 4 == 1:
                            assert 4*u <= 3*x+1
                            assert 2*step(step(v)[0])[0] == 27*x+7
                        else:
                            assert x % 12 == 11
                    sharp += 1
                else:
                    assert y >= 16*x+1
        for k in range(-8, 3):
            z = 5 * Fraction(2)**k
            for y in range(max(1, int(z*x)-3), int(z*(3*x+1)/3)+5):
                if y % 2 == 0:
                    continue
                v, b = step(y)
                crossing = y > z*x and v <= z * Fraction(2)**(a-b) * u
                assert crossing == (0 < 3*(y-z*x) <= z-1)
                if not crossing or max(y, v) >= 15*x+2:
                    continue
                assert v == 5*u and (2*y == 5*x+1 or y == 10*x+3)
                if k == -1:
                    assert x % 4 == 1
                    if x % 3 and y % 3:
                        assert x % 3 == 2
                ties += 1
    assert ties == 75
    x = 31
    for _ in range(9):
        x, _ = step(x)
    assert x == 155
    print(f"{ties} weak crossings at the fivefold threshold")
    assert sharp == 50
    print(f"{reversals} strict reversals, {sharp} cases at k=3")


if __name__ == "__main__":
    main()
