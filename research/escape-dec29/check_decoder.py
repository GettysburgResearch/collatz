"""Check the two local bases and exact recovery modulo 3 in Decoder.md."""

from check_period import next_table


def numerator(table, d, q, y):
    steps = [(row[y] - (table[i-q][y] if i >= q else 0)) % 3
             for i, row in enumerate(table[:q+d])]
    for _ in range(d-1):
        steps = [(x-y0) % 3 for x, y0 in zip(steps, [0] + steps)]
    return steps


def multiplicity(poly, eps):
    count = 0
    while len(poly) > 1:
        div = [poly[-1]]
        for a in reversed(poly[1:-1]):
            div.append((a + eps*div[-1]) % 3)
        if (poly[0] + eps*div[-1]) % 3:
            return count
        poly = div[::-1]
        count += 1
    assert poly[0]
    return count


def independent(rows):
    basis = {}
    for w in rows:
        x = w
        for p, y in basis.items():
            if x[p]:
                x = [(a-x[p]*b) % 3 for a, b in zip(x, y)]
        assert any(x)
        p = next(i for i, a in enumerate(x) if a)
        basis[p] = [(x[p]*v) % 3 for v in x]


def run(d, r):
    s, q = d-1, 2*3**(r+d-1)
    D, columns = 3**s, 3**r
    tables = []
    for a in range(columns):
        table = [[int(i == a) for i in range(columns)]] + [[0]*columns]*(q+d-1)
        for _ in range(d):
            table = next_table(table)
        tables.append(table)
    for y in range(1, 3**(d+r)):
        if y % 3 == 0:
            continue
        p = [numerator(t, d, q, y) for t in tables]
        independent(p)
        for k in range(2 * columns // 3):
            for eps in (1, -1):
                val = multiplicity(p[0], eps)
                assert val == D*k + eps*s*(k % 2), (d, r, y, k, eps, val)
            p = [[(a-b) % 3 for a, b in zip(v, u)] for u, v in zip(p, p[1:])]
    print("depth", d, "source trits", r, "targets", q, "rank", columns)


if __name__ == "__main__":
    for total in range(2, 6):
        for r in range(1, total):
            run(total-r, r)
