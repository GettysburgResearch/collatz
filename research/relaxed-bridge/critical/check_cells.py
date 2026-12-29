"""Exact finite cylinder counts, input overlaps and lower-grade rank identities."""

from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import product
from math import comb


def path(v, length):
    q = 0
    for _ in range(length):
        q += v % 2
        v = (3*v+1)//2 if v % 2 else v//2
    return q, v


def nested(n):
    raw = Counter()
    concordant = 0
    for a in range(2**n):
        j = Counter()
        for s in range(1, n+1):
            x = a >> (n-s)
            q, z = path(x, s)
            j[q] += 1
            if s == n:
                # Shifted input is read by the same parity word.
                assert path(x+2**s, s) == (q, z+3**q)
                concordant += 1
        raw.update(j)
    for q in range(1, n+1):
        total = sum(2**(n-s)*comb(s, q) for s in range(q, n+1))
        assert raw[q] == total
        assert Q(total, 2**n) < 2
    return concordant


def density(n):
    """P^n of the unit box, as one trit class and real interval per word."""
    box = []
    for word in product((0, 1), repeat=n):
        c = q = 0
        for j, b in enumerate(word):
            c = c * 3**b + b * 2**j
            q += b
        scale = 3**q
        start = Q(c, 2**n)
        end = start+Q(scale, 2**n)
        # Real endpoints and trit congruence use the same composition.
        trit = c * pow(2**n, -1, scale) % scale
        box.append((q, trit, start, end))
    assert sum((r-l)/3**q for q, _, l, r in box) == 1
    return box

def overlap(n):
    intervals = density(n)
    by_words = Counter()
    for q, a, l, r in intervals:
        for j, b, v, w in intervals:
            if j > q or a % (3**j) != b:
                continue
            length = max(Q(0), min(r, w)-max(l, v))
            by_words[q-j] += length / (3**q)
    # Maxwell (3) with both inputs equal to the unit box.
    for d in range(n+1):
        power = 3**d
        good = 0
        for x in range(2**n):
            q, y = path(x, n)
            for c in range(1-power, 1):
                j, z = path(power*x+c, n)
                good += (q == d+j and y == z)
        assert by_words[d] == Q(good, power*2**n), (n, d, good)
    return len(intervals)


def first_visits(b, n):
    # Invert n times, stopping a branch on an earlier visit.
    active = {b: 0}
    for _ in range(n):
        back = {}
        for y, q in active.items():
            if 2*y != b:
                back[2*y] = q
            if y % 3 == 2 and (2*y-1)//3 != b:
                back[(2*y-1)//3] = q+1
        active = back
    events = defaultdict(list)
    for x, q in active.items():
        assert path(x, n) == (q, b)
        events[(x-1)*3**q].append((q, x))
        events[x*3**q].append((q, None))
    # Endpoint multiplication by 2^n makes every coordinate integral.
    # Close before opening two adjacent half-open cells of one grade.
    factors = sorted(events)
    current = {}
    marked = pairs = 0

    for left, right in zip(factors, factors[1:]):
        for q, x in sorted(events[left], key=lambda event: event[1] or 0):
            if x is None:
                current.pop(q)
            else:
                assert q not in current
                current[q] = x
        if not current:
            continue
        marked += len(current)*(right-left)
        pairs += len(current)*(len(current)-1)//2 * (right-left)
        s = Q(left+right, 2)
        assert 0 < s <= b*2**n
        for rank, (q, x) in enumerate(sorted(current.items())):
            v = x-s/(3**q)
            assert 0 < v < 1
            count = 0
            for d in range(1, q+1):
                launch = 3**d*x-int(3**d*v)
                if active.get(launch) == q-d:
                    assert current[q-d] == launch
                    count += 1
            assert rank == count
    assert marked == sum(3**q for q in active.values())
    return len(active), pairs


if __name__ == "__main__":
    seeds = nested(12)
    boxes = sum(overlap(n) for n in range(1, 8))
    rows = [first_visits(b, n) for b in (1, 2, 4, 5, 7, 19, 27)
            for n in range(1, 25)]
    assert sum(pairs for _, pairs in rows) > 0
    print(f"PASS {seeds} nested inputs, {boxes} boxes, {len(rows)} first-visit dates,"
          f" {sum(size for size, _ in rows)} witnesses")
