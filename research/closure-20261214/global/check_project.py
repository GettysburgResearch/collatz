"""Finite identities for PROJECT.md. These do not test the limit theorem."""
from fractions import Fraction
from itertools import product


def trit_residue(x, modulus):
    return x.numerator * pow(x.denominator, -1, modulus) % modulus


def profile(word):
    """All finite affine prefix data, in inverse order."""
    scale = Fraction(1)
    real = Fraction(0)
    rows = [(scale, real)]
    for bit in word:
        real += scale * bit / 2
        scale *= Fraction(3**bit, 2)
        rows.append((scale, real))
    return rows


def crossing(scales, level):
    # Positive t stands for 2^{-q}; the strict test d_i > q is scale_i < t.
    for i, scale in enumerate(scales):
        if scale < level:
            assert scale * 2 >= level
            return i, scale / level
    raise AssertionError("test level outside the padded path")


def check(n):
    buckets = {}
    for word in product((0, 1), repeat=n):
        rows = profile(word)
        scale, real = rows[-1]
        k = sum(word)
        terminal = trit_residue(real, 3**k) - 2 * 3**k
        source = (terminal - real) / scale
        assert source.denominator == 1
        source = int(source)
        for i, (s, b) in enumerate(rows):
            point = (terminal - b) / s
            assert point.denominator == 1
            suffix = profile(word[i:])[-1]
            assert b + s * suffix[1] == real
            assert s * suffix[0] == scale
            assert (point - suffix[1]) / suffix[0] == source
            if i:
                assert point % 2 == word[i - 1]
        key = (k, terminal)
        buckets.setdefault(key, []).append(real)
        scales = [s for s, b in profile(word + (0,) * (2 * n + 3))]
        for depth in range(n + 1):
            level = Fraction(1, 2**depth)
            i, x = crossing(scales, level)
            for change in (Fraction(1, 2), Fraction(3, 2)):
                if level * change > 1:
                    continue
                j, y = crossing(scales, level * change)
                # Translating the scanner state at i gives the same j and y.
                normalized = [s / scales[i] for s in scales]
                assert crossing(normalized, change / x) == (j, y)
    for (k, terminal), vals in buckets.items():
        unit = Fraction(3**k, 2**n)
        vals.sort()
        for x, y in zip(vals, vals[1:]):
            assert y - x >= unit and ((y - x) / unit).denominator == 1


if __name__ == "__main__":
    for n in range(1, 9):
        check(n)
    print("Affine spacing, suffix and scanner identities checked through 8 bits.")

