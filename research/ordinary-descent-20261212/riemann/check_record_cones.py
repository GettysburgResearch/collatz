"""Independent finite ledgers for RECORD_CONES.md. No simulated asymptotics."""
from collections import defaultdict
from fractions import Fraction


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def forward(bucket, stop):
    hits = defaultdict(set)
    parents = defaultdict(set)
    for x in range(1, bucket[-1] * 2**stop+1):
        y, j, high = x, 0, -1
        entered = False
        for t in range(stop+1):
            if y in bucket and 22*t-35*j > high:
                hits[y, t, j].add(x)
                if t and not entered:
                    parents[y, t].add(x)
            if t and 22*t-35*j > 0:
                entered = True
            high = max(high, 22*t-35*j)
            j += y % 2
            y = step(y)
    return hits, parents


def inverse(y, stop):
    cells = {(0, 0): {y}}
    for t in range(1, stop+1):
        for j in range(t+1):
            if 22*t <= 35*j:
                continue
            left = {2*x for x in cells.get((t-1, j), ())}
            right = {(2*x-1)//3 for x in cells.get((t-1, j-1), ()) if x % 3 == 2}
            assert left.isdisjoint(right)
            if left or right:
                cells[t, j] = left | right
    return cells


def residue_locality(y, t, j, block):
    shift = 3**j
    next_block = inverse(y+shift, t).get((t, j), set())
    assert next_block == {x+2**t for x in block}


def trit_identity(y, t, j, cells):
    old = cells.get((t-1, j-1), set())
    v = lambda b: sum((Fraction(y, x) for x in b), Fraction(0))
    err = v(cells[t, j])-(v(cells.get((t-1, j), set()))+v(old))/2
    signed = sum((Fraction((3*int(x % 3 == 2)-1)*y, 2*x) for x in old), Fraction(0))
    correction = sum((Fraction(3*y, 2*x*(2*x-1)) for x in old if x % 3 == 2), Fraction(0))
    assert err == signed + correction


def main():
    targets = range(3, 31)
    stop = 11
    hits, parents = forward(targets, stop)
    count = cells_checked = parent_count = 0
    for y in targets:
        cells = inverse(y, stop)
        seen = set()
        for t in range(stop+1):
            recent = set()
            for j in range(t+1):
                b = cells.get((t, j), set())
                assert hits[y, t, j] == b
                assert seen.isdisjoint(b)
                seen.update(b)
                count += len(b)
                if not b:
                    continue
                residue_locality(y, t, j, b)
                if t:
                    trit_identity(y, t, j, cells)
                    cells_checked += 1
                for x in b:
                    if not t:
                        continue
                    v, d, pos = x, 0, False
                    for r in range(t):
                        d += -13 if v % 2 else 22
                        if d > 0 and r+1 < t:
                            pos = True
                        v = step(v)
                    if not pos:
                        assert 1 <= d <= 22
                        recent.add(x)
            assert recent == parents[y, t]
            parent_count += len(recent)
    print("Record starts, nonempty positive-time cells, first-record transitions:",
          count, cells_checked, parent_count)


if __name__ == "__main__":
    main()
