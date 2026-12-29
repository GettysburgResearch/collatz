"""Construct a separated relaxed Collatz word directly, without a table."""
import argparse
from math import isqrt
import sys
from check_route import audit

POW = (1, 3, 9, 27)


def crossing(start, reverse, cap):
    """First crossing by slot count, with slot-boundary slope at most cap.

    Return endpoint, chronological forward word. Reverse searches require
    a unit throughout and an ordinary first reverse slot.
    """
    n = start.bit_length()
    limit = 2*(4131+50*n) if reverse else 3*(start+1).bit_length()+493
    # grade -> (current integer, last slot edited) -> traversal-order word
    layer = {0: {(start, reverse): ''}}
    powers = [1]
    for b in range(1, limit+1):
        den = 1 << b
        nxt = {}
        for i, states in layer.items():
            while len(powers) < i+4:
                powers.append(3*powers[-1])
            for k, r in enumerate(POW):
                p = powers[i+k]
                numer, denom = (den, p) if reverse else (p, den)
                if numer > cap*denom:
                    continue
                hit = 100000*numer <= 99999*denom
                edited = k >= 2
                for (z, guard), path in states.items():
                    if guard and edited:
                        continue
                    if reverse:
                        w, rem = divmod(4*z+1-r, 2*r)
                        if rem or w <= 0 or w % 3 == 0:
                            continue
                    else:
                        if (z-k) % 2:
                            continue
                        w = (r*(2*z+1)-1)//4
                    word = path+str(k)
                    if hit:
                        if 200000*w > 199999*start:
                            raise ArithmeticError('crossing did not contract')
                        return w, word[::-1] if reverse else word
                    nxt.setdefault(i+k, {})[w, edited] = word
        if not nxt:
            break
        layer = nxt
    return None


def attempt(x, y, floor):
    """Find a whole route, raising each local ceiling if necessary."""
    used = floor

    def reduce(z, reverse):
        nonlocal used
        cap = floor
        while True:
            pair = crossing(z, reverse, cap)
            if pair is not None:
                used = max(used, cap)
                return pair
            cap *= 2

    left, right = [], []
    while x >= 1 << 26:
        x, word = reduce(x, False)
        left.append(word)
    for _ in range(592):
        if x == 1:
            break
        k = x % 2
        x = (3*x+1)//2 if k else x//2
        left.append(str(k))
    if x != 1:
        raise ArithmeticError('endgame bound exceeded')
    while y > 1:
        y, word = reduce(y, True)
        right.append(word)
    return ''.join(left)+''.join(reversed(right)), used


def route(x, y):
    if min(x, y) <= 0 or y % 3 == 0:
        raise ValueError('need positive endpoints, with 3 not dividing target')
    if x == y:
        return ''
    n = max(x, y).bit_length()
    ell = n.bit_length().bit_length()
    word, _ = attempt(x, y, 1)
    if (len(word) << (isqrt(ell)//100)) > 128*n*n:
        # A uniform ceiling gives the determinant estimate asymptotically.
        other, _ = attempt(x, y, (n+1)**36)
        word = min(word, other, key=len)
    return word


def verify(x, y, word):
    counts = audit(x, y, word)
    if any(i >= '2' and j >= '2' for i, j in zip(word, word[1:])):
        raise ValueError('adjacent edits')
    if counts['edits'] != sum(k >= '2' for k in word):
        raise ValueError('wrong number of violations')
    return counts


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('x', type=int)
    parser.add_argument('y', type=int)
    parser.add_argument('--check', action='store_true',
                        help='check a word on stdin instead of searching')
    args = parser.parse_args()
    if args.check:
        print(verify(args.x, args.y, sys.stdin.read().strip()))
    else:
        digits = route(args.x, args.y)
        print(verify(args.x, args.y, digits), file=sys.stderr)
        print(digits)
