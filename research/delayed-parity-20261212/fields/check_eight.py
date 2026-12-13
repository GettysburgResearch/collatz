"""Exact inequalities for the obstruction on the odd residues modulo eight."""
from fractions import Fraction as F

from check_sixteen import STEPS, check, surviving


def certify():
    for t, num, lb in [(12, 108674, 276), (20, 114871, 274),
                       (41, 132870, 250), (83, 177770, 164)]:
        r = F(num, 100000)
        check(r**100 > 2**t)
        lower = F(sum(surviving(r)), 2**STEPS)-F(1, 2000000)
        check(lower > F(lb, 1000))
    check(F(82, 100)**100 * 2**29 > 1)
    check(3**1000 > 2**1584)
    exact = F(2*(8*274+21*250), 100000) + F(2*18*12*276, 10000000)
    exact += F(29*164, 100000)
    check(exact == F(2083232, 10000000) > F(208, 1000))
    return exact


if __name__ == "__main__":
    print("Lower comparison", certify())
