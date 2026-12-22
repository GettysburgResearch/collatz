"""Exhaust the two-group and two-color tables of XOR.md.

Run python3 -B xor_rows.py without -O. Uses the companion replay.py.
"""
from fractions import Fraction
from itertools import combinations

from replay import clock, leaf, row_value, run, wire, wire_tables

H = 12
WIDTHS = (1, 2, 3)


def diameter(u, v, d):
    return max(u, d+v) - min(0, d)


def legal_pairs(k):
    # The two input positions are x and x+u, with x reduced modulo B.
    B = 1 << k
    table = {u: {} for u in WIDTHS}
    for x in range(B):
        a, q = row_value(x, k)
        M = 3**q
        if M >= B:
            continue
        for u in WIDTHS:
            b, p = row_value(x+u, k)
            if p == q and abs(a-b) in WIDTHS:
                table[u][x] = q, (a, b), (B*a-M*x, B*b-M*(x+u))
    return table


def contraction_row(k, table, u, v, r):
    B = 1 << k
    for x, (q, left, c_left) in table[u].items():
        z = (x+r) % B
        right_info = table[v].get(z)
        if right_info is None:
            continue
        p, right, c_right = right_info
        if p != q:
            continue
        M = 3**q
        constants = c_left+c_right
        if max(constants)-min(constants) > H*(B-M):
            continue
        # For each possible cross-pair collision there is at most one lift.
        # Only lifts with input diameter > H need a contraction.
        if any(diameter(u, v, z-x+B*((a-b)//M)) > H
               for a in left for b in right if (a-b) % M == 0):
            continue
        return k, q, x
    return None


def contraction_table():
    unresolved = {(u, v, 0) for u in WIDTHS for v in WIDTHS}
    rows = {}
    sizes = []
    for k in range(1, 16):
        table = legal_pairs(k)
        lifts = {(u, v, d+(j << (k-1))) for u, v, d in unresolved for j in (0, 1)}
        unresolved = set()
        for u, v, d in sorted(lifts):
            row = contraction_row(k, table, u, v, d)
            if row is None:
                unresolved.add((u, v, d))
            else:
                rows[u, v, d, k] = row
        sizes.append(len(unresolved))
    assert not unresolved
    print("Unresolved contraction classes", sizes)
    return rows


def canonical(a, b):
    m = min(min(a), min(b))
    u = tuple(sorted({i-m for i in a}))
    v = tuple(sorted({i-m for i in b}))
    return (u, v) if u < v else (v, u)


def small_row(a, b, limit, solved):
    for k in range(1, limit+1):
        for x in range(1 << k):
            _, q = row_value(x, k)
            for d in a[1:]+b:
                if row_value(x+d, k)[1] != q:
                    break
            else:
                first = [row_value(x+d, k)[0] for d in a]
                second = [row_value(x+d, k)[0] for d in b]
                if canonical(first, second) in solved:
                    return k, q, x
    return None


def small_table():
    groups = [a for j in (1, 2) for a in combinations(range(H+1), j)]
    universe = {(a, b) for a in groups for b in groups if a[0] == 0 and not set(a) & set(b)}
    assert len(universe) == 870
    solved = {((0,), (1,)): None}
    sizes = [1]
    for limit in range(5, 14):
        new_rows = {}
        for a, b in sorted(universe - solved.keys()):
            row = small_row(a, b, limit, solved)
            if row:
                new_rows[a, b] = row
        solved.update(new_rows)
        sizes.append(len(solved))
    assert solved.keys() == universe
    print("Solved small colorings", sizes)
    return solved


def xor_tail(d, contraction, small, complement=0):
    # Entries correspond to the four assignments (i, b), with b varying faster.
    assert abs(d) >= 2
    offsets = (0, -1, d, d-1)
    rows = []

    def apply(row, base):
        k, q, x = row
        x -= base
        y, s = run(x, k)
        assert s == q
        results = [run(x+w, k) for w in offsets]
        assert all(r == q for _, r in results)
        rows.append((k, q, x, y))
        return tuple(z-y for z, _ in results)

    while max(offsets)-min(offsets) > H:
        a, b = min(offsets[:2]), min(offsets[2:])
        u, v = abs(offsets[0]-offsets[1]), abs(offsets[2]-offsets[3])
        d = b-a
        old = diameter(u, v, d)
        key = next((u, v, d % (1 << k), k) for k in range(1, 16)
                   if (u, v, d % (1 << k), k) in contraction)
        offsets = apply(contraction[key], a)
        assert len(set(offsets)) == 4 and max(offsets)-min(offsets) < old
    while True:
        a = (offsets[0], offsets[3])
        b = (offsets[1], offsets[2])
        state = canonical(a, b)
        if small[state] is None:
            break
        offsets = apply(small[state], min(offsets))
    # Reverse adjacent orientation if necessary using 74,75 -> 17,16.
    desired = 2*complement-1
    if offsets[1] != desired:
        offsets = apply((7, 3, 74), min(offsets))
    assert offsets == (0, desired, desired, 0)
    k, q, x, y = rows[-1]
    rows[-1] = k, q, x, y+complement
    return rows


def exact_launch(rows):
    v = Fraction(0)
    for k, q, x, y in rows[::-1]:
        v = x + (v-y)*Fraction(1 << k, 3**q)
    return v


def exact_run(v, k):
    q = 0
    for _ in range(k):
        assert v.denominator & 1
        e = v.numerator & 1
        v = (3**e*v+e)/2
        q += e
    assert v.denominator & 1
    return v, q


def main():
    contraction = contraction_table()
    small = small_table()
    for q in (0, 1, 2, 8, 16, 100, 1000):
        for sign in (1, -1):
            xor_tail(sign*4*3**q, contraction, small)
    wires = wire_tables()
    programs, bits = leaf(3, 11, 1168)
    k, q = clock(programs[0])
    head = wire(4 << k, wires)
    cases = 0
    for flip in (0, 1):
        tail = xor_tail(4*3**q, contraction, small, flip)
        launches = []
        for child, b in zip(programs, bits):
            rows = head+child+tail
            l, p = clock(rows)
            launch = exact_launch(rows)
            launches.append(launch)
            for i in (0, 1):
                assert exact_run(launch-i, l) == (-(i ^ b ^ flip), p)
                cases += 1
        assert all(w-z == launches[1]-launches[0] for z, w in zip(launches, launches[1:]))
    print("Exact affine switch cases", cases)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O so that all checks are active.")
    main()
