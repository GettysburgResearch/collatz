"""Construct and verify a finite identity matrix on ordinary binary starts."""
from collections import defaultdict
from itertools import combinations

from check_signed import require, run
from check_stream import step


def raw_group(m, j):
    t = 6+2*j
    length = t+m
    weight = m//4
    inv = pow(3, -weight-3, 2**length)
    grouped = defaultdict(list)
    for places in combinations(range(m), weight):
        c = 7
        p = j, 1
        for k in range(m):
            bit = int(k in places)
            p, _ = step(p, bit)
            if bit:
                c = 3*c + 2**(t+k)
        low = -(c+2*3**(weight+2))*inv % 2**length
        y = ((3*low+2)*3**(weight+2)+c) >> length
        grouped[p[0], y].append((low, p))
    group = max(grouped.values(), key=len)
    offsets = {d % 2**s for low, (s, d) in group}
    require(len(offsets) == len(group))
    common = {run(3*low+2, length)[0] for low, _ in group}
    require(len(common) == 1)
    return group, length, common.pop()


def suffix(p, n):
    """One explicit choice. The proof only requires that suitable suffixes exist."""
    w = []
    for k in range(n):
        r, d = p
        if r == 0:
            a = int(d < 0 and d % 2)
        elif r > 0:
            a = d % 2
        else:
            a = 0
        w.append(a)
        p, _ = step(p, a)
    require(p == (0, 0))
    return w


def binary_check(m):
    group, length, y = raw_group(m, 16*m)
    s = group[0][1][0]
    n = 5*s
    h = length+n
    inv = pow(3, -(m//4)-3, 2**n)
    min_count_gap = min_length_gap = h
    for low, p in group:
        w = suffix(p, n)
        c = count = 0
        for i, bit in enumerate(w):
            if bit:
                c = 3*c + 2**i
                count += 1
        # Solve for the same upper bits across the complete column.
        target = -c*pow(3, -count, 2**n) % 2**n
        upper = (target-y)*inv % 2**n + 2**n
        target_end, target_tape = run((upper << length)+low, h)
        for row, _ in group:
            b = (upper << length)+row
            require(2**h <= b < 2**(h+1) and b % 4 == 1)
            end_a, tape = run(3*b+2, h)
            end_b, partner = run(b, h)
            require(end_a == target_end and sum(tape)+1 == sum(target_tape))
            if row != low:
                min_count_gap = min(min_count_gap, sum(partner)-sum(target_tape))
                min_length_gap = min(min_length_gap, end_b.bit_length()-target_end.bit_length())
            require(tape[length:] == tuple(w))
            require((end_a == end_b) == (row == low))
    require(min_count_gap > 0 and min_length_gap > 0)
    print(m, h, length, len(group), min_count_gap, min_length_gap)


if __name__ == "__main__":
    print("m steps cut identity_size min_count_gap min_length_gap")
    for size in (12, 16, 20, 24):
        binary_check(size)

