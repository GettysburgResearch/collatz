"""Check a slot word on stdin by raw integer operations. No table needed."""
import argparse
import sys


def audit(x, y, word):
    if min(x, y) <= 0:
        raise ValueError('nonpositive input')
    peak, edits, mul = x, 0, 0
    for index, digit in enumerate(word, 1):
        if digit not in '0123':
            raise ValueError(f'invalid digit at slot {index}')
        for _ in range(int(digit)):
            edits += int(x % 2 == 0)
            x = 3*x+1
            peak = max(peak, x)
            mul += 1
        if x % 2:
            raise ValueError(f'illegal division at slot {index}')
        x //= 2
    if x != y:
        raise ValueError('wrong endpoint')
    return dict(slots=len(word), edits=edits, raw=mul+len(word),
                peak_bits=peak.bit_length())


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('x', type=int)
    p.add_argument('y', type=int)
    a = p.parse_args()
    print(audit(a.x, a.y, sys.stdin.read().strip()))
