"""Finite interval and record identities behind Excess. Run with assertions."""
from fractions import Fraction

TARGET = 1
CUTOFF = 256


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def first_visit_row(depth):
    """All starts hitting TARGET for the first time at depth."""
    row = [TARGET]
    for _ in range(depth):
        next_row = []
        for z in row:
            next_row.append(2*z)
            if z % 3 == 2 and (2*z-1)//3 != TARGET:
                next_row.append((2*z-1)//3)
        row = next_row
    return row


def visit_data(x, cap):
    assert x > CUTOFF
    score = q = peak = 0
    last, j, at_j = x, 0, 0
    for t in range(1, cap+1):
        q += x % 2
        x = step(x)
        score = 11*t-20*q
        if score > peak:
            peak = score
            if x > CUTOFF:
                last, j, at_j = x, t, q
        if x == TARGET:
            return t, q, last, j, at_j
    return None


def strict_inverse(y, h):
    """Enumerate backward paths with positive score on every suffix."""
    row = [(y, 0)]
    for t in range(1, h+1):
        next_row = []
        for z, q in row:
            next_row.append((2*z, q))
            if z % 3 == 2 and 11*t > 20*(q+1):
                next_row.append(((2*z-1)//3, q+1))
        row = next_row
    return row


def length(intervals):
    """Union length in numerator units on the common denominator 2**m."""
    stop = total = 0
    for left, right in sorted(intervals):
        total += max(0, right-max(stop, left))
        stop = max(stop, right)
    return total

def terminal_scan(m, limit):
    for y in range(CUTOFF+1, limit+1):
        result = visit_data(y, m)
        if result:
            l, q, _, j, _ = result
            if j == 0 and 2*l > m:
                yield y, l, q


def check(m, limit=4096):
    late, early = {}, {}
    selected = set()
    target_atoms = set()
    for x in first_visit_row(m):
        if x <= CUTOFF:
            continue
        t, q, y, h, j = visit_data(x, m)
        assert t == m
        interval = ((x-1)*3**q, x*3**q)
        assert 0 <= interval[0] < interval[1] <= 2**m
        if 2*h < m:
            late[x] = interval
            if y <= limit:
                selected.add(x)
                target_atoms.add((y, m-h, q-j))
        else:
            early[x] = interval

    scan = set(terminal_scan(m, limit))
    assert scan == target_atoms
    mass = sum((Fraction(1, y) for y, _, _ in scan), Fraction(0))
    from_scan, trimmed = {}, {}
    for y, l, q in scan:
        for x, j in strict_inverse(y, m-l):
            interval = ((x-1)*3**(q+j), x*3**(q+j))
            assert x not in from_scan
            from_scan[x] = interval
            if m-l <= m*mass:
                trimmed[x] = interval
    assert from_scan == {x: late[x] for x in selected}

    l1, l2 = length(early.values()), length(late.values())
    union = length(list(early.values()) + list(late.values()))
    overlap = l1+l2-union
    assert 0 <= overlap <= min(l1, l2)
    assert length(trimmed.values()) <= length(from_scan.values()) <= l2
    return (len(early), len(late), len(scan), len(selected), len(trimmed), overlap)


if __name__ == "__main__":
    for depth in (24, 30, 36, 39):
        print(depth, check(depth))
