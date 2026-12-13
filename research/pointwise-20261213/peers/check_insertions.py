"""Integer checks for TWO-INSERTIONS.md, with a finite digit certificate."""

from itertools import product

DIGITS = (
    0, 78519691373, 153850243181, 230147780288, 307462463789,
    385136233515, 458150677547, 538250373621, 611264817653,
    689935264160, 761770262228, 824999966420, 898660960772,
    957938497236, 992298235604, 1063612688900, 1127151079124,
    1202011203659, 1280199434540, 1349476291796, 1422277968272,
    1496662702160, 1573723812290, 1634422452674,
)

BASE3 = 191629695460
TRIPLE = ("1110101001111011111101101101101011100",
          "11110010111110100111010011111110101011",
          "111111110110101100100100011111100111111")
RESET = ("11110101100110101110101111010110110",
         "1001111011111011011100100101110110",
         "010110110111111011011101010110010")
D_STAR = 3016578537


def formal(word, initial):
    z = initial
    for j, bit in enumerate(word):
        if bit == "1":
            z = 3 * z + 2**j
    return z


def check(k, c, words):
    for a, word in enumerate(words, 1):
        assert (len(word), word.count("1")) == (3*k+a, 2*k+a)
        assert formal(word, -5) + 5 * 2**len(word) == -(3**a - 2**a) * c


def recover(offset):
    """Read the low bit of the affine numerator to reconstruct its word."""
    acc = 5*(9**13 - 8**13) + offset
    count = 26
    word = ""
    for _ in range(39):
        if acc % 2:
            assert count > 0
            count -= 1
            acc -= 3**count
            word += "1"
        else:
            word += "0"
        acc //= 2
    assert count == 0 and acc == 0
    assert formal(word, -5) + 5*8**13 == offset
    return word


def test():
    base = ("1111000111110101", "11101011010110111")
    check(5, 115484, base)
    for bits in product((0, 1), repeat=8):
        c, words = 115484, base
        for k, e in enumerate(bits, 5):
            c = 9*c - e*2**(3*k+2)
            words = (words[0] + ("101" if e else "110"),
                     words[1] + ("011" if e else "110"))
            check(k+1, c, words)
            assert c % 8 == 4
            if e:
                assert c % 3
    check(12, BASE3, TRIPLE)
    check(13, 8*BASE3, tuple("110" + s for s in TRIPLE))
    assert BASE3 % 8 == 4 and 0 < BASE3 < 2**38
    assert sorted(DIGITS) == list(DIGITS) and DIGITS[0] == 0
    assert len({d % 8**13 for d in DIGITS}) == len(DIGITS)
    assert len(DIGITS)*8**26 > 9**26
    gap = max(b-a for a, b in zip(DIGITS, DIGITS[1:]))
    assert gap*(9**26 - 8**26) <= DIGITS[-1]*8**26
    assert BASE3*(9**13 - 8**13) < 2**39 * DIGITS[-1]
    for d in DIGITS:
        packets = tuple(recover(v*d) for v in (4, 10, 19))
        check(25, 9**13*BASE3 - 2**39*d,
              tuple(w+p for w, p in zip(TRIPLE, packets)))
    for a, (word, h) in enumerate(zip(RESET, (36, 30, 19)), 1):
        assert (len(word), word.count("1")) == (36-a, 24-a)
        assert formal(word, -5) + 5*2**len(word) == h*D_STAR
    for r in (1, 3, 11):
        q = 2**(74+3*r)
        c = q + 9**(12+r)*BASE3 - 54*D_STAR*9**r*2**38
        assert c % 8 == 4 and (c-q) % 9**r == 0
        check(24+r, c, tuple(w+p+"110"*r+"1"*a
                             for a, (w, p) in enumerate(zip(TRIPLE, RESET), 1)))
    print("Seeds, two-length updates, 24 digits, 72 packets, gap bounds and prefix lifts pass.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O")
    test()
