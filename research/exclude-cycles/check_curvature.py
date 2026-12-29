"""Small exact arithmetic checks for the rectangle and entropy arguments."""

from collections import Counter
from itertools import combinations, product


def energy(points):
    counts = Counter((x[0]-y[0], x[1]-y[1]) for x in points for y in points)
    return sum(c*c for c in counts.values())


def check_rectangle(points):
    """Labels are x, y, x+y on pairs, with exact pair-difference recovery."""
    k = len(points)
    labelsets = [{x for x, _ in points}, {y for _, y in points},
                 {x+y for x, y in points}]
    a, b, c = sorted(map(len, labelsets))
    e = energy(points)
    assert 16 * a**7 * b**7 * c**4 * e >= k**12
    assert 16 * (a*b*c)**6 * e >= k**12
    rows, columns = labelsets[:2]
    edges = set(points)
    byrow = {x: {y for y in columns if (x, y) in edges} for x in rows}
    bycol = {y: {x for x in rows if (x, y) in edges} for y in columns}
    full = good = 0
    for (x, y), (u, v) in product(points, repeat=2):
        if (x, v) in edges and (u, y) in edges:
            full += 1
            if (len(byrow[x] & byrow[u])*2*len(rows)**2*len(columns) >= k*k
                and len(bycol[y] & bycol[v])*2*len(columns)**2*len(rows) >= k*k):
                good += 1
    assert full * len(rows)**2 * len(columns)**2 >= k**4
    assert 2 * good * len(rows)**2 * len(columns)**2 >= k**4


def check_parity():
    """Verify the missing-choice implication at finitely many depths."""
    values = range(1, 513)
    depth = 9
    signs = {}
    for x in values:
        y = x
        bits = []
        for _ in range(depth):
            bits.append(y % 2)
            y = ((3*y+1) if y % 2 else y) // 2
        signs[x] = tuple(bits)
    assert len(set(signs.values())) == 2**depth
    for b in range(1, 6):
        good = [x for x in values if all(
            any(signs[x][i:i+b]) for i in range(depth-b+1))]
        for j in range(depth+1):
            counts = Counter((x % (1 << j), x % (1 << (j+b))) for x in good)
            occupancies = Counter(low for low, _ in counts)
            assert max(occupancies.values(), default=0) < 1 << b


def main():
    if not __debug__:
        raise RuntimeError("Enable assertions")
    board = list(product(range(3), repeat=2))
    count = 0
    for n in range(1, len(board)+1):
        for points in combinations(board, n):
            check_rectangle(points)
            count += 1
    check_parity()
    print(f"{count} graphs and 512 parity paths checked")


if __name__ == "__main__":
    main()
