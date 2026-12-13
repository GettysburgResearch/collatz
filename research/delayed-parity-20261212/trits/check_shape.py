"""Prefix and covariance checks for AFFINE and SHAPE. All arithmetic exact."""

from fractions import Fraction
from itertools import product


def require(value):
    if not value:
        raise AssertionError("trit affine identity failed")


def trit_words(k):
    modulus = 3**k
    for gaps in product(range(1, 5), repeat=k):
        bits = tuple(b for g in gaps for b in [1] + [0] * (g - 1))
        numerator = 0
        for i, bit in enumerate(bits):
            numerator = 3**bit * numerator + bit * (1 << i)
        require(numerator % 2 == 1)
        yield bits, numerator, numerator * pow(2, -len(bits), modulus) % modulus


def inverse(y, bits):
    z = [Fraction(y)]
    for b in reversed(bits):
        z.append((2 * z[-1] - b) / (3**b))
    return z[::-1]


def matches():
    pos = neg = same = 0
    for k in (1, 2, 3):
        words = list(trit_words(k))
        for (w, a, y), (v, b, z) in product(words, repeat=2):
            if z == y and w != v:
                # Orientation with nonnegative multiplier exponent.
                lo, hi = sorted(((len(w), a), (len(v), b)))
                h = hi[1] - (lo[1] << (hi[0] - lo[0]))
                require(h != 0 and h % 3**k == 0)
                same += 1
            for d, h in product(range(3), (-2, -1, 1, 2)):
                if d > len(w) or (2**d * y + h - z) % 3**k:
                    continue
                ell = len(v) - len(w) + d
                c = Fraction(2**len(v), 3**k) * (
                    2**d * Fraction(a, 2**len(w)) + h - Fraction(b, 2**len(v)))
                cw = inverse(5, w)
                cv = inverse((5 << d) + h, v)
                require(cv[0] == Fraction(2)**ell * cw[0] + c)
                if ell >= 0:
                    require(c.denominator == 1)
                    pos += 1
                else:
                    require((c * 2**(-ell)).denominator == 1)
                    neg += 1
                for i in range(max(0, -ell), len(w) - d + 1):
                    j = i + ell
                    diff = sum(v[:j]) - sum(w[:i])
                    if diff >= 0:
                        disp = cv[j] - 3**diff * cw[i]
                    else:
                        disp = cw[i] - 3**(-diff) * cv[j]
                    require(disp.denominator == 1)
                    require(diff != 0 or disp != 0)
    require(min(pos, neg, same) > 0)
    return pos, neg, same


def covariance():
    checks = 0
    for n in range(1, 6):
        for v in product((-2, 1, 3), repeat=n):
            matrix = sum(Fraction(v[i] * v[j], 2**abs(i - j))
                         for i, j in product(range(n), repeat=2))
            peeled = sum(sum(Fraction(v[i], 2**(j - i)) for i in range(j + 1))**2
                         * (Fraction(3, 4) if j < n - 1 else 1) for j in range(n))
            require(peeled == matrix > 0)
            checks += 1
    return checks


if __name__ == "__main__":
    pos, neg, same = matches()
    print(f"trit shape: {pos} forward and {neg} reversed alignments,"
          f" {same} equal cells, {covariance()} covariance identities")
