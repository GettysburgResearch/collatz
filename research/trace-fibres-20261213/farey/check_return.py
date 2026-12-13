"""Exact finite tests for RETURN.md. Requires Python 3.10+ only."""

from fractions import Fraction as Q
from itertools import combinations_with_replacement, product
from math import ceil, floor, gcd


def verify(test, *context):
    if not test:
        raise ValueError(context)


def lower(slope):
    a, b = slope.numerator, slope.denominator
    return tuple((j + 1) * a // b - j * a // b for j in range(b))


def farey(order):
    return sorted(Q(a, b) for b in range(1, order + 1)
                  for a in range(b + 1) if gcd(a, b) == 1)


def run(pair, word):
    z = tuple(range(len(pair[0])))
    for letter in word:
        z = tuple(pair[letter][d] for d in z)
    return z


def sign(value):
    return (value > 0) - (value < 0)


def flags(mapping):
    directions = tuple(sign(y - x) for x, y in enumerate(mapping))
    dual = tuple(sum(y < k for y in mapping) for k in range(len(mapping) + 1))
    fixed = tuple(k for k, j in enumerate(dual) if j == k)
    return directions, fixed


def check_ordered():
    tests = 0
    for n in range(1, 6):
        # One pair of interior slopes in every interval. These need
        # not be each other's Farey neighbors to share the tests.
        points = farey(n + 1)
        samples = []
        for left, right in zip(points, points[1:]):
            middle = Q(left.numerator + right.numerator,
                       left.denominator + right.denominator)
            other = Q(left.numerator + 2 * right.numerator,
                      left.denominator + 2 * right.denominator)
            samples.append((lower(middle), lower(other)))
        maps = list(combinations_with_replacement(range(n), n))
        for pair in product(maps, repeat=2):
            for w, v in samples:
                left, right = run(pair, w), run(pair, v)
                verify(flags(left) == flags(right), pair, w, v)
                tests += 1
    return tests


def admissible(word, left, right):
    for i in range(len(word)):
        for j in range(i + 1, len(word) + 1):
            n = j - i
            if not floor(left * n) <= sum(word[i:j]) <= ceil(right * n):
                return False
    return True


def factor(word, tiles):
    # A finite word can start partway through a tile.
    todo = {(0, tile[k:]) for tile in tiles for k in range(len(tile))}
    seen = set()
    while todo:
        i, rest = todo.pop()
        if (i, rest) in seen:
            continue
        seen.add((i, rest))
        end = min(len(word), i + len(rest))
        if word[i:end] != rest[:end-i]:
            continue
        if end == len(word):
            return True
        todo.update((end, tile) for tile in tiles)
    return False


def check_parsing():
    checks = 0
    points = farey(8)
    for left, right in zip(points, points[1:]):
        a, b = lower(left), lower(right)
        middle = Q(left.numerator + right.numerator,
                   left.denominator + right.denominator)
        verify(lower(middle) == a + b, left, right)
        for word in product(range(2), repeat=9):
            if not admissible(word, left, right):
                continue
            # Use a two-sided periodic source whenever its full
            # family of blocks meets the prescribed count bounds.
            if admissible(word * 2, left, right):
                verify(factor(word * 3, (a, b)), left, right, word)
                checks += 1

        # A changing sequence of rational increments, including both
        # endpoints, run as an extendible segment.
        for pattern in product((left, right), repeat=6):
            for phase in (Q(0), Q(2, 7), Q(5, 6)):
                u = phase
                schedule = []
                for x in pattern * 5:
                    u += x
                    schedule.append(floor(u))
                    u -= floor(u)
                w = tuple(schedule)
                verify(factor(w, (a, b)) and factor(w[::-1], (a, b)),
                       left, right, phase, pattern)
                checks += 2
    return checks


def rounded(t, d):
    return ((2 << t) * d + 1) // 3


def check_distances():
    count = 0
    for slope in farey(64):
        p, q = slope.numerator, slope.denominator
        if q < 5:
            continue
        word = lower(slope)
        for d in range(1, q - 2):
            current = d
            values = []
            for t, e in enumerate(word):
                values.append((t * p % q, current))
                current = rounded(e, current)
            if current != d or max(u for _, u in values) > q - 3:
                continue
            y = [u for _, u in sorted(values)]
            verify(2 * y[-1] - y[0] == 1, slope, d, y)
            verify(y == sorted(y, reverse=True), slope, d, y)
            count += 1
    return count


def check_grouping():
    count = 0
    # Small lower endpoint, small upper endpoint, cases m = 1.
    for a, b in [(Q(1, 2), Q(5, 9)), (Q(2, 3), Q(7, 11)),
                 (Q(0), Q(1, 8)), (Q(1), Q(8, 9))]:
        m, n = a.denominator, b.denominator
        verify(m < n and abs(a - b) == Q(1, m * n), a, b)
        for copies in range(20):
            group = ((lower(a) * copies + lower(b)) if a < b
                     else (lower(b) + lower(a) * copies))
            slope = Q(copies * a.numerator + b.numerator, copies * m + n)
            verify(lower(slope) == group, a, b, copies)
            count += 1
    return count


if __name__ == '__main__':
    print('parsing cases', check_parsing(), flush=True)
    print('grouped words', check_grouping(), flush=True)
    print('rounded fixed profiles', check_distances(), flush=True)
    print('ordered map comparisons', check_ordered(), flush=True)
