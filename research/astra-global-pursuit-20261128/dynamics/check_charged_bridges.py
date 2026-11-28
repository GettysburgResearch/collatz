"""Exact finite controls for projected rational-base source bridges."""

from collections import Counter
from fractions import Fraction
import json

from check_growing_blocks import require
from check_rational_base import encode, scan, value


def path(residue, steps):
    letters = []
    for _ in range(steps):
        odd = residue % 2
        letters.append(odd)
        residue = (3**odd * residue + odd) // 2
    return letters


def audit(residue, length, counts):
    letters = path(residue, length)
    h = letters.count(0)
    source = residue % (1 << h)
    if not source:
        return
    v = Fraction(source)
    suffix = ()
    charge = 0
    seen = 0
    previous = None
    word = encode(v)
    wrong = None
    for i, odd in enumerate(letters):
        if wrong is None and int(v) % 2 != odd:
            wrong = i
        v = (3**odd * v + odd) / 2
        if odd:
            suffix += (1,)
            if word is not None:
                word += (1,)
        else:
            suffix, j = scan(suffix)
            if word is not None:
                out, carry = scan(word)
                word = None if carry else out
            charge += (1 << seen) * j
            seen += 1
            if 1 << seen > source:
                bit = (charge - source) // (1 << seen)
                require(charge == source + (bit << seen) and bit in (0, 1),
                        'binary projection')
                if previous is not None:
                    require(2 * bit == previous + j, 'one absorbing bit')
                    require(not previous or j == 1, 'rejection transmits units')
                    counts['projected_bit_transitions'] += 1
                previous = bit
        expected_den = 1 if wrong is None else 1 << (i + 1 - wrong)
        require(v.denominator == expected_den, 'first wrong parity denominator')
    accepted = charge == source
    q = length - h
    require(v == Fraction(3, 2)**q * Fraction(source - charge, 1 << h) + value(suffix),
            'signed prefix endpoint')
    require(accepted == (word is not None) == (encode(v) is not None),
            'three equivalent finite acceptance tests')
    d = v.denominator.bit_length() - 1
    threshold = Fraction(3, 2)**d
    if d and 3*v < threshold:
        require(not accepted, 'low endpoint negative prefix')
        counts['low_height_rejections'] += 1
    if v >= 2*(threshold - 1):
        require(accepted, 'high endpoint positive prefix')
        counts['high_height_acceptances'] += 1
    counts['accepted' if accepted else 'rejected'] += 1


def main():
    counts = Counter()
    for length in range(1, 13):
        for residue in range(1 << length):
            audit(residue, length, counts)
    print(json.dumps(dict(sorted(counts.items())), sort_keys=True, indent=2))


if __name__ == '__main__':
    main()
