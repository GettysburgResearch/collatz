"""Finite checks for the last record identity. Python 3.10+, assertions on."""
from collections import Counter
from fractions import Fraction
from math import comb


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def crossing(x, a, b, cap):
    d = 0
    for t in range(1, cap+1):
        d += a-b*(x & 1)
        x = step(x)
        if d > 0:
            return t, x
    return None


def row(y, t, a, b):
    """Inverse enumeration. Every new suffix must have positive score."""
    paths = [(y, 0)]
    for _ in range(t):
        nxt = []
        for z, score in paths:
            nxt.append((2*z, score+a))
            if z % 3 == 2 and score+a > b:
                nxt.append(((2*z-1)//3, score+a-b))
        paths = nxt
    return {x for x, _ in paths}


def finite_flow(y, t, a, b, cutoff):
    left = row(y, t, a, b)
    # Factor by the last strict increase. Work from all possible last blocks.
    right = Counter()
    for length in range(1, t+1):
        for x in row(y, length, a, b):
            assert x > y > cutoff
            if crossing(x, a, b, length) == (length, y):
                right.update(row(x, t-length, a, b))
    assert right == Counter(left)
    assert sum(Fraction(1, z) for z in left) == sum(Fraction(v, z) for z, v in right.items())
    return len(left)


def ballot(a, b, n):
    counts = Counter({0: 1})
    for length in range(1, n+1):
        new = Counter()
        for j, v in counts.items():
            for k in (j, j+1):
                if b*k >= a*length:
                    new[k] += v
        counts = new
        for k, v in counts.items():
            assert (length+1)*v <= (b*k-a*length+b-a)*comb(length+1, k+1)


def partition(max_x, a, b, cutoff):
    # The cap is a check on the finite sample. Never infer divergence from it.
    cap = 10000
    terminals = Counter()
    examples = []
    rows = Counter()
    for z in range(cutoff+1, max_x+1):
        y, t = z, 0
        while True:
            next_record = crossing(y, a, b, cap)
            assert next_record is not None, (a, b, z, y)
            s, new_y = next_record
            if new_y <= cutoff:
                break
            assert new_y < y
            t, y = t+s, new_y
        terminals[y] += 1
        rows[t, y] += 1
        if z == y:
            u = y
            for j in range(s):
                if u == 1:
                    examples.append((s-j, y, j, s))
                    break
                u = step(u)
        # Independent forward scan, comparing against the entire score history.
        u, d, best, pos, value = z, 0, 0, 0, z
        for i in range(1, t+s+1):
            d += a-b*(u & 1)
            u = step(u)
            if d > best:
                if u <= cutoff:
                    assert i == t+s
                    break
                best, pos, value = d, i, u
        assert (pos, value) == (t, y)
    assert sum(terminals.values()) == max_x-cutoff
    # Compare genuinely truncated rows. Avoid enumerating unbounded ancestors.
    for y in terminals:
        for t in range(10):
            assert rows[t, y] == sum(x <= max_x for x in row(y, t, a, b))
    print(f"slope {a}/{b}, L={cutoff}, through {max_x}, terminal values {len(terminals)},"
          f" most extra steps (extra, y, first 1, crossing) {max(examples, default=None)}")


if __name__ == "__main__":
    for a, b, cutoff in [(11, 20, 2), (3, 5, 16), (5, 8, 64)]:
        m = next(z for z in range(1, 2*cutoff+4, 2) if step(z) > cutoff)
        assert (3*m+1)**a < 2**b*m**a
        ballot(a, b, 240)
        total = sum(finite_flow(y, t, a, b, cutoff)
                    for y in range(cutoff+1, cutoff+25) for t in range(1, 21))
        print("finite-flow entries", total)
        partition(2**14, a, b, cutoff)
