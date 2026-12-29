"""Finite arithmetic checks of Quarter.md, using only the Python standard library."""
from fractions import Fraction as F
from itertools import product


def T(x):
    return x//2 if x % 2 == 0 else (3*x+1)//2


def ancestors(y, s, units):
    # Entries are (launch, q) where q is the number of odd steps to y.
    assert not units or y % 3
    rows = [[(y, 0)]]
    for _ in range(s):
        row = []
        for v, q in rows[-1]:
            row.append((2*v, q))
            if v % 3 == 2:
                x = (2*v-1)//3
                if not units or x % 3:
                    row.append((x, q+1))
        rows.append(row)
    return rows


def price(row, c):
    # Omit the common terminal-grade factor.
    return min(3**q*(x+c) for x, q in row)


def crossing(x, y, grade, horizon):
    out = [(x, y, grade)]
    while x != y:
        grade += y % 2 - x % 2
        x, y = T(x), T(y)
        out.append((x, y, grade))
        assert len(out) <= horizon+1
    assert grade == 0 and min(g for _, _, g in out) < 0
    return out


def switches(row, units, n):
    best = {}
    for x, q in row:
        best[q] = min(x, best.get(q, x))
    for q, q2 in product(best, repeat=2):
        if q <= q2:
            continue
        x, y, J = best[q], best[q2], q-q2
        c = F(y-3**J*x, 3**J-1)
        if not F(1, 4) < c < F(1, 2):
            continue
        if price(row, c) != 3**q*(x+c):
            continue
        assert J >= 2 + units
        crossing(x, y, J, n)
        yield x, y, J, c


def check():
    totals = []
    for units in [False, True]:
        count = 0
        for v in range(1, 501):
            if units and v % 3 == 0:
                continue
            rows = ancestors(v, 10, units)
            for n, row in enumerate(rows[1:], 1):
                # The minimum glues to the next complete date.
                assert price(row, F(1, 2)) == 2*price(rows[n-1], F(1, 4))
                count += len(list(switches(row, units, n)))
        totals.append(count)
    print("Active interior pairs through depth 10, all and units", totals)
    assert min(totals) > 0
    row = ancestors(281, 8, True)[8]
    x, y, J, c = 295, 7976, 3, F(11, 26)
    assert (x, y, J, c) in list(switches(row, True, 8))
    path = crossing(x, y, J, 8)
    assert path[-1] == (281, 281, 0)
    print("Switch at", c, "with grades", [g for _, _, g in path])
    for u in range(1, 1001):
        v, q, B = u, 0, F(0)
        for n in range(32):
            assert 2**n*(4*v+1) == 3**q*(4*u+1+4*B)
            B += F(2**n, 4*3**q)
            q += v % 2
            v = T(v)
    print("Quarter prefix identity verified for starts 1..1000 through date 31")


if __name__ == '__main__':
    check()
