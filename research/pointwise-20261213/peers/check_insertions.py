"""Integer checks for TWO-INSERTIONS.md. No search is needed."""

from itertools import product


def formal(word, initial):
    z = initial
    for j, bit in enumerate(word):
        if bit == "1":
            z = 3 * z + 2**j
    return z


def check(k, c, words):
    assert 0 < c < 2**(3*k+2)
    for a, word in enumerate(words, 1):
        assert (len(word), word.count("1")) == (3*k+a, 2*k+a)
        assert formal(word, -5) + 5 * 2**len(word) == -(3**a - 2**a) * c


def test():
    base = ("1111000111110101", "11101011010110111")
    check(5, 115484, base)
    for bits in product((0, 1), repeat=8):
        c, words = 115484, base
        for k, e in enumerate(bits, 5):
            c = 9 * c - e * 2**(3*k+2)
            words = (words[0] + ("101" if e else "110"),
                     words[1] + ("011" if e else "110"))
            if not 0 < c < 2**(3*(k+1)+2):
                break
            check(k+1, c, words)
            assert c % 8 == 4
            if e:
                assert c % 3
    triple = ("1110101001111011111101101101101011100",
              "11110010111110100111010011111110101011",
              "111111110110101100100100011111100111111")
    check(12, 191629695460, triple)
    check(13, 8 * 191629695460, tuple("110" + s for s in triple))
    print("Two-insertion identities, update controls, and three-insertion words pass.")


if __name__ == "__main__":
    test()
