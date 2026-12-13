"""Integer certificate for the 1/16 survival cutoff in SHORT_WORDS.md."""

from fractions import Fraction


def descent():
    longest = 0
    for n in range(3, 2**20, 2):
        x = n
        for count in range(1, 10001):
            y = 3 * x + 1
            x = y // (y & -y)
            if x < n:
                longest = max(count, longest)
                break
        else:
            raise AssertionError((n, x))
    return longest


def small_scales(first=17):
    weight = sum(Fraction(1, a) for a in range(8, 16))
    total = Fraction(0)
    for h in range(first, 901):
        width = (3**h + 2**h - 1) // 2**h
        nwords = 1
        power = 1
        count = 0
        for q in range(1, h + 1):
            power *= 3
            units = 2 * ((power + width) // 3) + 2
            count += min(nwords, units)
            nwords = nwords * (h - q) // q
        total += Fraction(count, 2**h)
    return weight * total


def verify():
    finite = small_scales()
    r = Fraction(99, 100)
    assert 3**5 < r**5 * 2**8
    assert 3**3 < r**5 * 2**5
    assert 901 * Fraction(3, 4)**901 <= r**901
    assert Fraction(902, 901) * Fraction(3, 4) < r
    tail = 4 * r**901 / (1 - r)
    finite_end = Fraction(18, 8 * 2**16)
    assert finite_end < Fraction(35, 10**6)
    assert finite + tail + finite_end < Fraction(207, 25)
    # log(2) = 2 atanh(1/3), so the first two terms suffice.
    assert 12 * (Fraction(2, 3) + Fraction(2, 81)) > Fraction(207, 25)
    high = small_scales(65)
    assert high < Fraction(2027721, 10**6)
    assert tail < Fraction(46706, 10**6)
    lower_log_two = Fraction(2, 3) + Fraction(2, 81) + Fraction(2, 1215)
    assert high + tail + finite_end < 3 * lower_log_two
    return finite, tail, high


if __name__ == "__main__":
    print("longest odd descent to a smaller state below 2^20", descent())
    finite, tail, high = verify()
    print("finite contribution below", (10**6 * finite // 1 + 1), "/10^6")
    print("finite contribution from 2^68 below", (10**6 * high // 1 + 1), "/10^6")
    print("remaining contribution below", (10**6 * tail // 1 + 1), "/10^6")
