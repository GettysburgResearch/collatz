"""Exact checks of ALIASES at small trit depths."""
from collections import Counter
from fractions import Fraction


def add(table, x, y, r, q):
    if table[y] is None or x < table[y][0]:
        table[y] = (x, {r: q})
    elif x == table[y][0]:
        assert r not in table[y][1]
        table[y][1][r] = q


def inverse(n):
    top = 3**n
    table = [None]*(top+1)

    def visit(r, q, c):
        if r <= 2*q:
            den = 3**q
            y0 = c*pow(1 << r, -1, den) % den
            for y in range(y0 or den, top+1, den):
                x, rem = divmod((y << r)-c, den)
                assert x > 0 and not rem
                add(table, x, y, r, q)
        if r < 2*n:
            visit(r+1, q, c)
            if q < n:
                visit(r+1, q+1, 3*c + (1 << r))

    visit(0, 0, 0)
    return table


def forward(n):
    top = 3**n
    table = [None]*(top+1)
    for x in range(1, top+1):
        y, q = x, 0
        for r in range(2*n+1):
            if q > n:
                break
            if y <= top:
                add(table, x, y, r, q)
            q += y % 2
            y = (3*y+1)//2 if y % 2 else y//2
    return table


def scan(n):
    row = inverse(n)
    assert row == forward(n)
    counts = Counter()
    mass = Fraction(0)
    seen = set()
    for x, arrivals in row[1:]:
        if n not in arrivals:
            continue
        assert x not in seen
        seen.add(x)
        mass += Fraction(1, x)
        previous = max((r for r in arrivals if r < n), default=None)
        if previous is None:
            counts["pending"] += 1
        else:
            mark = n-previous, arrivals[n]-arrivals[previous]
            counts[mark] += 1
            assert mark == (2, 1) and x == 1
    assert counts[(2, 1)] == (n >= 2)
    print(n, len(seen), dict(counts), float(mass))


if __name__ == "__main__":
    for n in range(1, 9):
        scan(n)

