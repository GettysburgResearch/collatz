"""Finite exact checks for DISCOUNT.md."""
from fractions import Fraction


def T(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def path(x, r):
    for _ in range(r):
        x = T(x)
    return x


def inverse_rows(y, R):
    row = [y]
    for r in range(R + 1):
        yield r, row
        row = [2 * x for x in row] + [(2 * x - 1) // 3 for x in row if x % 3 == 2]


def candidates(y, R, B):
    for r in range(R + 1):
        for x in range(1, int(B) + 1):
            if path(x, r) == y:
                yield x, r
        for q in range(r + 1):
            L = Fraction(y << r, 3 ** q)
            for x in range(max(1, int(L - 2 * B)), int(L) + 1):
                if path(x, r) == y:
                    yield x, r


def discounted(y, lam):
    R = 0
    while lam ** (R + 1) <= y:
        R += 1
    B = 1 / (3 * (1 - 1 / lam))
    result = min((lam ** r * x, x, r) for x, r in candidates(y, R, B))
    return R, result


def capped(y, R):
    return min(candidates(y, R, Fraction(R, 3)))


def check_discount(lam, ymax):
    table = {}
    for y in range(1, ymax + 1):
        R, result = discounted(y, lam)
        assert result == min((lam ** r * min(row), min(row), r)
                             for r, row in inverse_rows(y, R))
        table[y] = result
    selected = {}
    for y, (_, x, r) in table.items():
        z = T(y)
        if z not in table:
            continue
        if table[z][:2] == (lam * table[y][0], x):
            assert z not in selected
            selected[z] = y
        for i in range(r + 1):
            u = path(x, i)
            if u in table:
                assert table[u] == (lam ** i * x, x, i)
    for z, (_, x, r) in table.items():
        if r > 0:
            u = path(x, r - 1)
            if u in table:
                assert selected[z] == u
    print("discount", lam, "targets", ymax, "selected edges", len(selected))


def check_capped(ymax, R):
    count = 0
    for y in range(1, ymax + 1):
        exact = (y, 0)
        for r, row in inverse_rows(y, R):
            exact = min(exact, (min(row), r))
            assert capped(y, r) == exact
            count += 1
    print("time caps tested", count)


if __name__ == "__main__":
    check_discount(Fraction(4, 3), 128)
    check_discount(Fraction(7, 5), 256)
    check_capped(128, 10)

