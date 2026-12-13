"""Check the constants and sample the formal identities in GENERAL.md."""
from fractions import Fraction as F
from itertools import product
from check_lift import D, W, B, branch, test


def check():
    test()
    lo, hi = F(52296, 10**6), F(52298, 10**6)
    assert hi * 114 < 6 and 9 * hi < F(48, 100)
    assert lo * F(17, 8) > F(1, 9) and lo * 116 > 6
    assert lo * 31 > F(8, 5) and 3**5 < 2**8
    assert F(2, 9) - lo < F(1, 5) and 270 * (F(2, 9) - F(1, 5)) == 6
    # Test signed changes of both signs and arbitrary formal insertions.
    for n in range(1, 7):
        for bits in product("01", repeat=n):
            w = "".join(bits)
            a = w.count("1")
            defect = (branch(F(-5), w) + 5) * 2**n
            assert defect.denominator == 1
            assert abs(defect) <= 6 * 3**a * 2**(n-a)
            if not defect:
                assert w == B*(n//3)
                continue
            for x, y in product(D, repeat=2):
                v = B + W[x-y] + B*2
                g = F(9, 8)**2 * F(x-y, 8**9)
                assert branch(F(-5), v) + 5 == g
                mu = 1 + 3**a * g / defect
                z = F(37)
                assert branch(mu*(z+5)-5, v+w) == mu*(branch(z, B*12+w)+5)-5
    print("Constants and formal identities through six insertion bits passed.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O")
    check()
