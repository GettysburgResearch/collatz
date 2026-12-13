"""Direct checks for the signed word construction in LIFT.md."""
from fractions import Fraction as F
from itertools import product

B = "110"
D = [0, 280848384, 342248004, 623096388]
W = {
    -623096388: "111110101111100110101110010",
    -342248004: "111110101110010110110110110",
    -280848384: "110110110111101110101110010",
    -61399620: "111110101111000010111110110",
    0: B*9,
    61399620: "111000111111101110101110010",
    280848384: "110110110111010010111110110",
    342248004: "111000111110110110110110110",
    623096388: "111000111111010010111110110",
}


def branch(z, word):
    for bit in word:
        z = (3*z+1)/2 if bit == "1" else z/2
    return z


def test():
    words = {x-y for x, y in product(D, repeat=2)}
    assert W.keys() == words
    for d, w in W.items():
        assert len(w) == 27 and w.count("1") == 18 and set(w) == {"0", "1"}
        assert (branch(F(-5), w) + 5) * 8**9 == d
        assert not d or d % 8**9
    assert 4 * max(D) < 10 * (9**9 - 8**9)
    # a = 2/9 - log2(9/8). Endpoints are proved by powers.
    lo, hi = F(52296, 10**6), F(52298, 10**6)
    for x, sign in [(lo, +1), (hi, -1)]:
        b = F(2, 9) - x
        assert ((8**b.denominator << b.numerator) - 9**b.denominator)*sign > 0
    assert lo*F(17, 8) > F(1, 9) and lo*80 > 4
    # log2 11 < 3.46, leaving room for both floor losses.
    assert 11**100 < 2**346 and 8*hi+F(1, 9)+F(346, 100) < 4
    print("Nine words, all sixteen signed differences, and slope inequalities passed.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O")
    test()
