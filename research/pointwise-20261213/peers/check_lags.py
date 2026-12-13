"""Exact arithmetic in LAGS.md."""
from fractions import Fraction as F
from itertools import product
from check_templates import numerator

TABLE = [
    (0, 0, "0", "0"),
    (1, 1, "1", "1"),
    (5, 5, "110", "110"),
    (5, 0, "1100", "0011"),
    (5, 1, "1100", "0101"),
    (0, 1, "000101", "100100"),
    (0, 5, "0001111", "1101100"),
    (1, 0, "11100001", "01110100"),
    (1, 5, "111000001111", "011111100100"),
]


def main():
    for start in range(1, 11):
        x = start
        for _ in range(20):
            x = (3*x+1)//2 if x % 2 else x//2
        assert x in {1, 2}
    for u, v, w, out in TABLE:
        p = w.count("1")
        assert len(out) == len(w) and out.count("1") == p
        assert 8*numerator(out) == 5*numerator(w) + 3*u*3**p - 3*v*2**len(w)
        for a, b, c, _ in TABLE:
            for d, _, e, _ in TABLE:
                if a == v and d == b:
                    assert (w+c+e)[:3] == {0: "000", 1: "111", 5: "110"}[u]
    assert 1 + F(9, 8)**2 - F(9, 8)**3 == F(431, 512)
    for tail in ("AAB", "BAAB"):
        w = "AAB" + tail
        assert w.endswith("AAB")
        for i in range(len(tail)):
            assert w[i+3] in (w[i], w[i+2])
    words = ["111111001100", "111101101100", "111110110001", "111100111100"]
    assert all(len(w) == 12 and w.count("1") == 8 for w in words)
    nums = list(map(numerator, words))
    assert nums[1:3] == [7985, 8705]
    assert all(2*x-y in nums for x, y in product(nums[1:3], repeat=2))
    assert 2 - F(3**8, 2**12) == F(1631, 4096)
    print("Two lag rules, nine affine changes and all three-bit overlaps pass.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O")
    main()
