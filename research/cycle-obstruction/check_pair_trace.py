"""Small exact tests of the lattice trace and principal restrictions."""
from collections import Counter
from itertools import product


def schedules():
    for k in range(1, 5):
        for gaps in product((1, 2, 3), repeat=k):
            n = sum(gaps)
            D = 2**n - 3**k
            if 0 < D <= 100:
                yield gaps, D


def test(gaps, D, pins):
    k = len(gaps)
    weights = [2**sum(gaps[:i]) * 3**(k-1-i) for i in range(k)]
    # Direct word sum convolution, without any rounding maps.
    counts = Counter({0: 1})
    for i, w in enumerate(weights):
        left, right = pins.get(i, (None, None))
        nxt = Counter()
        for b, c in product(range(3), repeat=2):
            if (left is None or b == left) and (right is None or c == right):
                for a, count in counts.items():
                    nxt[(a+(b-c)*w) % D] += count
        counts = nxt

    trace = Counter()
    # The lattice points are scaled by D. Every diagonal value
    # satisfies |D*u| <= 2 sum(weights), by the profile equation.
    bound = 2 * sum(weights)
    all_rows = {}
    for s in range(-bound, bound+1):
        rows = Counter({s: 1})
        for i in reversed(range(k)):
            left, right = pins.get(i, (None, None))
            nxt = Counter()
            for x, count in rows.items():
                t = (x << gaps[i])
                # y = (t - D*(b-c))/3. The missing digit is unique.
                if right is not None:
                    b = (t*pow(D, -1, 3)+right) % 3
                    nxt[(t-D*(b-right))//3] += count
                else:
                    for b in range(3) if left is None else (left,):
                        c = (b-t*pow(D, -1, 3)) % 3
                        nxt[(t-D*(b-c))//3] += count
            rows = nxt
        assert sum(rows.values()) == 3**(k-len(pins))
        assert all(y % D == s % D for y in rows)
        trace[s % D] += rows[s]
        all_rows[s] = rows
    assert counts == trace

    # Check consecutive input rows and all output pairs, then
    # all consecutive windows of up to six lattice points.
    for s, row in all_rows.items():
        if s+D in all_rows:
            other = all_rows[s+D]
            support = sorted(row.keys() | other.keys())
            for j, y in enumerate(support):
                for z in support[j+1:]:
                    assert row[y]*other[z] >= row[z]*other[y]
        win = range(s, min(s+6*D, bound+1), D)
        diagonal = sum(all_rows[y][y] for y in win)
        assert diagonal >= min(sum(all_rows[y][z] for z in win) for y in win)
    return len(all_rows)


def main():
    if not __debug__:
        raise RuntimeError("run with assertions enabled")
    total = 0
    cases = 0
    for gaps, D in schedules():
        k = len(gaps)
        for pins in ({}, {0: (1, None)}, {k-1: (None, 2)},
                     {i: ((i % 3, None) if i % 2 else (None, 1))
                      for i in range(k)}):
            total += test(gaps, D, pins)
            cases += 1
    print(f"Trace, minors and principal windows passed on {cases} cases and {total} rows.")


if __name__ == "__main__":
    main()
