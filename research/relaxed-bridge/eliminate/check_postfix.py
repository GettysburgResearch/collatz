"""Exact finite checks of the binary recodings in Postfix and SmallRepresentatives."""

from fractions import Fraction
from math import comb


def require(ok, stage):
    if not ok:
        raise ValueError(stage)


def shortcut(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def history(x, length):
    word = []
    numerator = odds = 0
    for i in range(length):
        word.append(x & 1)
        if x & 1:
            numerator = 3 * numerator + (1 << i)
            odds += 1
        x = shortcut(x)
    return tuple(word), x, odds, numerator


def trailing(x):
    return (x & -x).bit_length() - 1


def odd_counts(x, n):
    cost = 0
    for _ in range(n):
        x = 3 * x + 1
        h = trailing(x)
        cost += h
        x >>= h
    return x, cost


def check(max_bits=11):
    paired = quotient = moments = 0
    for b in range(max_bits + 1):
        words = set()
        shifts = set()
        branches = {}
        for x in range(1 << b, 2 << b):
            word, y, j, shift = history(x, b)
            require((y << b) == 3**j * x + shift, "affine shift")
            words.add(word)
            shifts.add((j, shift))
            for k in range(1, b + 1):
                u = x % (1 << (b - k))
                a = x >> (b - k)
                _, z, first, _ = history(u, b - k)
                _, _, q, d = history(history(x, b - k)[1], k)
                require(first + q == j and
                        (y << k) == 3**q * z + 3**j * a + d, "suffix shift")
                # Small L,k deliberately allow many collisions. Check all
                # same-prefix branches against their first representative.
                if k >= j:
                    continue
                for length in (1, 2, 3):
                    key = k, u, j, length, y % (1 << length)
                    if key not in branches:
                        branches[key] = a, d
                        continue
                    a0, d0 = branches[key]
                    approx = Fraction(d0 - d, a - a0)
                    p, den = approx.numerator, approx.denominator
                    diff = den * 3**j - p
                    require(diff > 0 and p % 2 and den % 2 and
                            max(abs(p), den) < 3**k, "rational branch")
                    precision = trailing(diff)
                    require(precision >= length, "congruence precision")
                    paired += 1
                    if precision > b:
                        continue
                    # Recut at exactly v_2(den * 3^j - p).
                    width = b - precision
                    v = x % (1 << width)
                    high = x >> width
                    _, parent, h, _ = history(v, width)
                    tail = history(history(x, width)[1], precision)[3]
                    numer = den * 3**(j - h) * parent + p * high + den * tail
                    value, rem = divmod(numer, 1 << precision)
                    require(rem == 0 and
                            ((diff >> precision) * high + value) == den * y,
                            "quotient identity")
                    quotient += 1
            if x & 1:
                for n in range(9):
                    endpoint, cost = odd_counts(x, n)
                    if endpoint >= 2 * 3**n:
                        continue
                    m = n - j
                    extra = cost - b - m
                    require(cost >= b and m >= 0, "octave inclusion")
                    require(extra >= m - history(y, m)[2], "extra evens")
                    height = Fraction(endpoint << cost, 3**n)
                    require(x <= height <= (x + 1) << (cost - n), "height bounds")
                    ratio = Fraction(3**n, endpoint)
                    require(ratio <= 1 << (m + extra), "least representative")
                    # Use s = 2 and orders p = 0,1,2 to keep all arithmetic exact.
                    for order in range(3):
                        weight = Fraction(3**n, 4**cost) * ratio**order
                        rewritten = 3**n / height**order / 2**((2 - order) * cost)
                        bound = (Fraction(3**j, 4**b) *
                                 Fraction(3 * 2**order, 4)**m /
                                 2**((2 - order) * extra))
                        require(weight == rewritten <= bound, "moment weights")
                        moments += 1
        require(len(words) == len(shifts) == 1 << b, "binary bijection")
        for j in range(b + 1):
            require(sum(q == j for q, _ in shifts) == comb(b, j), "binary counts")
    require(min(paired, quotient, moments) > 0, "nonempty tests")
    print(f"octaves 0..{max_bits}, pairs {paired}, recuts {quotient}, "
          f"moment terms {moments}")


if __name__ == "__main__":
    check()
