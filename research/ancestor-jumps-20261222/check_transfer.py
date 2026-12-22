"""Finite comparisons for Early, Marks and the ordinary trajectory definitions."""
import csv
from collections import Counter
from pathlib import Path
from fractions import Fraction as F
from itertools import product

from check_jumps import generate, inverse, make, require


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def phase_check():
    n = 12
    switches = cells = 0
    for x in range(2**n):
        bits, y = [], x
        for _ in range(n):
            bits.append(y % 2)
            y = step(y)
        u = make(tuple(bits))
        for k, ell, depth in [(2, 3, 2), (0, 0, 4), (4, 0, 0), (0, 4, 0)]:
            trits = 3**depth
            modulus = 3**u.q * trits
            factor = pow(2, -(n+ell), modulus)
            address = u.D * factor % modulus
            scaled = F(2**ell * trits * address, modulus)
            d = scaled - F(x, 2**n) - u.R / 2**n
            require(d.denominator == 1)
            d = int(d)
            require((2**n*d + x) % trits == 0 and (3**u.q*d + y) % 2**ell == 0)
            # Remove the real offset before asking for the exact cell.
            require(int((scaled-u.R/2**n)*2**k) == d * 2**k + (x >> (n-k)))
            cells += 1
            for i in range(0, n, 2):
                if bits[i:i+2] != [1, 0]:
                    continue
                v = make(tuple(bits[:i] + [0, 1] + bits[i+2:]))
                b = 1 + depth + sum(bits[:i])
                delta = (v.D*factor - address) % modulus
                require(F(delta, modulus) == F(pow(2, i-n-ell, 3**b), 3**b))
                switches += 1
    print(f"Phase cells {cells}, mixed switches {switches}")


def mark_check():
    # A tape begins at -3, the reference cut is 0, and the endpoint is 5.
    # Every inverse clock through 8 is tested, including starts before the cut.
    past, n = 3, 5
    total = past + n
    mod = 3**total
    words = {bits: make(bits) for length in range(total+1)
             for bits in product((0, 1), repeat=length)}
    positive = [[w for w in words.values() if w.n == j and w.positive]
                for j in range(total+1)]
    outcomes = Counter()
    for bits in product((0, 1), repeat=total):
        path = [words[bits[:i]] for i in range(total+1)]
        for start in range(9):
            z = [start]
            for e in bits:
                z.append(((3**e)*z[-1] + e) * pow(2, -1, mod) % mod)
            # Direct inverse search, including paths with negative prefixes.
            best = max((v for v in words.values() if inverse(z[-1], v.bits) is not None),
                       key=lambda v: (v.ratio, v.D))
            # A mark at the end of the compared block already suffices.
            marks = []
            for stop in range(total+1):
                for j in range(stop+1):
                    t = stop - j
                    u = words[bits[t:stop]]
                    for v in positive[j]:
                        if v.q < u.q or (2**j*z[stop]-v.D) % 3**v.q:
                            continue
                        gap = v.q - u.q
                        c, rem = divmod(v.D-u.D, 3**u.q)
                        require(not rem and (z[t]-c) % 3**gap == 0)
                        other, first = generate(u.bits, gap, c, True)
                        require(other == v.bits and first is not None)
                        if first == j:
                            marks.append((t, gap))
            for g in range(4):
                heights = [3**g * w.ratio / path[past].ratio for w in path]
                if min(heights) < 1:
                    continue
                equal = (past, g) in marks
                strict = any(3**gap > heights[t] for t, gap in marks)
                actual = best.n == n and best.ratio == heights[-1]
                require((equal and not strict) == actual, bits, start, g)
                require(strict == (best.ratio > heights[-1]))
                outcomes[equal, strict] += 1
    require(len(outcomes) == 4)
    print("Two-sided tests by (equal, strict)", dict(sorted(outcomes.items())))


def positive_counts(rows):
    # Independent of T iteration. Append one bit, retaining exactly the words
    # with strict prefix multipliers. Agreement with the physical column is
    # a check on this finite range only.
    require(len(rows) == 30)
    by_count = {0: 1}
    for n in range(1, 32):
        nxt = Counter()
        for q, count in by_count.items():
            for new_q in (q, q+1):
                if 3**new_q > 2**n:
                    nxt[new_q] += count
        by_count = nxt
        if n >= 2:
            index, growth, least, growth_next, least_next, lost = map(int, rows[n-2])
            require(index == n and sum(nxt.values()) == growth)
            require(0 <= lost and 0 <= least_next <= least <= growth)
            require(least_next + lost <= min(least, growth_next))
            require(least - least_next - lost <= growth - growth_next)
            if 3**min(nxt) > 2**(n+1):
                require(growth_next == growth and lost == least - least_next)
    print("Positive words agree with all 30 growth rows")


def ordinary(limit=20):
    # Maintain the forward-closed union of the orbits of every earlier launch.
    # A failure to reach the old set is an error, never an exclusion certificate.
    known = {1, 2}
    growth, ancestor, grades = Counter(), Counter(), Counter()
    continued, retained, lost = Counter(), Counter(), Counter()
    for x in range(2, 2**limit):
        y = x
        new = []
        while y not in known:
            new.append(y)
            require(len(new) < 10000, x)
            y = step(y)
        # The first len(new) states (starting at date zero) avoid all smaller arms.
        y, count = x, 0
        for i in range(1, limit+1):
            count += y % 2
            y = step(y)
            if y <= x:
                break
            if i >= x.bit_length():
                growth[i] += 1
                if step(y) > x:
                    continued[i] += 1
                    retained[i] += i + 1 < len(new)
                    lost[i] += i + 1 == len(new)
                if i < len(new):
                    ancestor[i] += 1
                    grades[i, count] += 1
        known.update(new)
    for i, expected in {12: (226, 65), 16: (2114, 646), 20: (27328, 7656)}.items():
        require((growth[i], ancestor[i]) == expected)
    with Path(__file__).with_name("retention.csv").open(encoding="ascii") as source:
        rows = list(csv.reader(source))[1:]
    positive_counts(rows)
    for i in range(2, limit+1):
        expected = (i, growth[i], ancestor[i], continued[i], retained[i], lost[i])
        require(tuple(map(int, rows[i-2])) == expected, i)
    for i in range(12, limit+1):
        row = {q: grades[i, q] for q in range(i+1) if grades[i, q]}
        require(sum(row.values()) == ancestor[i])
        print(f"n={i} G={growth[i]} A={ancestor[i]} A by odd count {row}")


if __name__ == "__main__":
    phase_check()
    mark_check()
    ordinary()
