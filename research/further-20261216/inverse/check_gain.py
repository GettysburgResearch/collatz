#!/usr/bin/env python3
"""Exact finite identities from GAIN. Needs only the Python standard library.

No asymptotic constants or Subspace Theorem input are tested.
"""
from collections import Counter, defaultdict
from math import comb
from itertools import product


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def numerator(tape, n):
    value = 0
    for i in range(n):
        if (tape >> i) & 1:
            value = 3 * value + (1 << i)
    return value


def iterate(x, n):
    bits = 0
    for i in range(n):
        b = x % 2
        bits += b << i
        x = ((1+2*b)*x + b) // 2
    return x, bits


def words(n):
    groups = defaultdict(dict)
    for tape in range(1 << n):
        grade = tape.bit_count()
        digit = numerator(tape, n)
        start = (-digit * pow(3, -grade, 1 << n)) % (1 << n)
        end, recovered = iterate(start, n)
        require(tape == recovered, 'parity bijection')
        require((end << n) == digit + start * 3**grade, 'affine identity')
        require(start not in groups[grade], 'nonunique row')
        groups[grade][start] = digit
    return groups


def test_coefficients(n):
    # Label all shifts modulo one full frequency period.
    # At z=1/4 record the exponent of the fourth root of unity.
    modulus = 1 << n
    count = 0
    for grade, row in words(n).items():
        require(len(row) == comb(n, grade), 'grade size')
        actual = Counter()
        expected = Counter()
        for left, right in product(row.values(), repeat=2):
            h = (right - left) % modulus
            actual[h, ((left + h - right) // modulus) % 4] += 1
        for h in range(modulus):
            shift = -h * pow(3, -grade, modulus)
            for start, digit in row.items():
                other = (start + shift) % modulus
                if other in row:
                    diff = digit + h - row[other]
                    require(diff % modulus == 0, 'nonintegral phase')
                    expected[h, (diff // modulus) % 4] += 1
                    count += 1
        require(actual == expected, 'shifted Fourier coefficient')
    return count


def test_holds(n):
    # All d modulo 2^n. Compare first disagreement positions and
    # the balanced-hold law over the intervening fresh input bits.
    holes = 0
    trials = 0
    for d in range(1, 1 << n):
        g = (d & -d).bit_length()-1
        for x in range(1 << n):
            u, a = iterate(x, g)
            v, b = iterate(x + d, g)
            require(a == b and (u-v) % 2, 'first disagreement')
            require((v-u) << g == d * 3**a.bit_count(), 'hold update')
            holes += int(g > 0)
            trials += 1
    return holes, trials


def test_locations(m, r):
    # All signed sums of r powers in B. The scaling makes these integral.
    windows = [(-2*m-6+i, 4*m+13) for i in range(7)]
    counts = {}
    trials = 0
    for offset, width in windows:
        require(offset <= -2*m and offset+width-1 >= 2*m, 'window support')
        symbols = [sign * 3**i for i in range(width) for sign in [-1, 1]]
        sums = Counter({0: 1})
        for _ in range(r):
            updated = Counter()
            for z, multiplicity in sums.items():
                for term in symbols:
                    updated[z+term] += multiplicity
            sums = updated
        require(sum(sums.values()) == (2*width)**r, 'sum count')
        for grade, row in words(m).items():
            scale = 3**(-offset-grade)
            for x, digit in row.items():
                valid = sum(sums[(z-digit)*scale] for z in row.values())
                key = grade, x
                require(valid == counts.setdefault(key, valid), 'location of interval')
                trials += 1
    return trials


def main():
    print('Checks for the exact identities in GAIN.md')
    count = sum(test_coefficients(n) for n in range(1, 11))
    print(f'{count} matching pairs in (6) through n=10, including the quarter shift.')
    holes, trials = test_holds(9)
    print(f'{trials} carry checks at n=9, {holes} with a positive initial hold.')
    count = sum(test_locations(m, r) for m in range(1, 5) for r in range(1, 5))
    print(f'{count} tests of (8) for m,r=1 through 4 at seven window locations.')


if __name__ == '__main__':
    main()
