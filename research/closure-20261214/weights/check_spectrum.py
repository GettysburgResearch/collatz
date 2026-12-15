"""Exact finite checks for SPECTRUM, with s=a=2 and interpolation power one."""
from collections import Counter
from fractions import Fraction


def finite_rows(y, depth):
    # Each tuple stores ancestor, corrected height, total odd count,
    # final critical root (the first minimum in height), time to that root.
    min_height = {(y, 0): Fraction(y)}
    rows = [[(y, Fraction(y), 0, y, 0)]]
    for n in range(1, depth + 1):
        row = []
        prev = rows[-1]
        for v, h, q, root, time in prev:
            for e in range(1 + (v % 3 == 2)):
                x = (2*v - e)//(3**e)
                p = h*2/(3**e)
                assert p == Fraction((1 << n)*y, 3**(q+e))
                u, t = root, time+1
                # Check by reading all original values, independent of the
                # parent recursion. The row is small enough to do this.
                actual, val = x, p
                m, best, when = val, actual, 0
                for i in range(n):
                    epsilon = actual % 2
                    actual = (3**epsilon*actual + epsilon)//2
                    val = val*3**epsilon/2
                    if val < m:
                        m, best, when = val, actual, i+1
                assert actual == y
                if p < min_height[root, n-1-time]:
                    u, t = x, 0
                assert (u, t) == (best, when)
                if t == 0:
                    min_height[x, n] = p
                row.append((x, p, q+e, u, t))
        rows.append(row)
    return rows, min_height


def verify(y, depth):
    rows, min_height = finite_rows(y, depth)
    low = [min(p for _, p, *_ in r) for r in rows]
    base = sum(Fraction(1, 4**n)/m**2 for n, m in enumerate(low))
    roots = Counter()
    cones = Counter()
    total = 0
    for n, row in enumerate(rows):
        top = max(q for _, _, q, _, _ in row)
        for x, p, q, u, t in row:
            assert p == low[n]*3**(top-q)
            total += Fraction(1, 4**n)/p**2
            if t == 0:
                roots[n, top-q] += 1
                assert x == u
            cones[n-t, u, t] += 1/p**2
    root_sum = 0
    for (n, k), count in roots.items():
        p = low[n]*3**k
        bound = sum(p/low[n-i] for i in range(n))/3
        assert count <= 1 + bound
        root_sum += count * Fraction(1, 4**n)/p**2
    # The proof gives 9/8 for the unit term and
    # (1/3)*(3/2)*2 = 1 for the interpolated term.
    assert root_sum <= Fraction(17, 8)*base
    for (n, root, t), mass in cones.items():
        assert mass*min_height[root, n]**2 <= (t+1)*(1+Fraction(t, 2))
    assert base <= total <= 3*root_sum
    return sum(map(len, rows)), len(min_height)


if __name__ == "__main__":
    counts = [verify(y, 15) for y in range(3, 403)]
    print("sites and roots", tuple(map(sum, zip(*counts))))

