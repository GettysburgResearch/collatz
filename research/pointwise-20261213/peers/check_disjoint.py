"""Bounded arithmetic controls. The proof for arbitrary k is in DISJOINT.md."""

from itertools import product


def trace(start, bits):
    for bit in bits:
        assert start % 2 == int(bit)
        start = ((3 * start + 1) if bit == "1" else start) // 2
    return start


def test_block(k, coeffs):
    n, p = 3*k + 1, 2*k + 1
    q = 2**(n+1)
    for add in (0, 1, 2):
        u = pow(3**p, -1, 2**n) + add * 2**n
        v = (3**p * u - 1) // 2**n
        assert trace(q*u - 5, "110"*k + "1") == q*v - 5
        for c, word in coeffs.items():
            assert trace(c*u - 5, word) == c*v - 5
            u0 = 8 * (add + 1)
            assert trace(c*u0 - 5, "110") == c*(9*u0//8) - 5


def test():
    for j in range(3):
        u = (5 * pow(81, -1, 32)) % 32 + 32*j
        v = (81*u - 5) // 32
        assert trace(32*u - 5, "11011") == 32*v - 5
        assert trace(23*u - 5, "01111") == 23*v - 5
        x = (-7 * pow(23, -1, 128)) % 128 + 128*j
        z = trace(x, "11")
        assert (z+5) % 32 == 0
        y = (23*x - 25) // 32
        assert 0 < y < x and trace(y, "11") == 23*((z+5)//32) - 5
    prev, count = 1, 2
    coeffs = {26: "1011", 17: "0111"}
    for k in range(1, 13):
        assert len(coeffs) >= count
        test_block(k, coeffs)
        for c in coeffs:
            assert c % 4
            while c % 9 == 0:
                c //= 9
            assert c % 3
            assert c > 2
        print(f"k={k}, coefficients={len(coeffs)}, Fibonacci lower bound={count}")
        prev, count = count, prev + count
        scale = 2**(3*k+1)
        new = {}
        for (c, word), (e, bits) in product(coeffs.items(),
                                              [(0, "110"), (2, "101"), (5, "011")]):
            value = 9*c - scale*e
            if 8*scale <= value <= 14*scale:
                assert value not in new
                new[value] = word + bits
        coeffs = new


if __name__ == "__main__":
    test()
