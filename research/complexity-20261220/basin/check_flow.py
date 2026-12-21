"""Finite checks for FLOW.md. Counts use no normalization until the last step."""
from collections import Counter
from math import asin, log2, pi, sqrt

if not __debug__:
    raise RuntimeError("Run without -O so the checks are active")


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def first_drop(x):
    if x == 1:
        return None
    y = step(x)
    while y >= x:
        y = step(y)
    return y


def cutoff_table(n):
    # All sources are greater than the largest threshold, so none enters at 0.
    top = 1 << n
    rows = [Counter() for _ in range(top+1)]
    for x in range(top+1, 2*top+1):
        r = top
        while r:
            if x <= r:
                for j in range(x, r+1):
                    rows[j][x] += 1
                r = x-1
            x = step(x)
    return rows


def finite_flow(n):
    top = 1 << n
    rows = cutoff_table(n)
    drops = [None]+[first_drop(x) for x in range(1, top+1)]
    w = [rows[r][r] for r in range(top+1)]
    current = 0
    for r in range(2, top+1):
        row, prev = rows[r], rows[r-1]
        assert min(row) > r/2 and max(row) <= r and sum(row.values()) == top
        new = row.copy()
        new[drops[r]] += new.pop(r, 0)
        assert new == prev
        merge = 2*w[r]*row[drops[r]]
        current += merge
        assert sum(x*x for x in prev.values())-sum(x*x for x in row.values()) == merge
        if r % 2 == 0:
            assert merge == 0
    assert current+sum(x*x for x in rows[top].values()) == top*top
    for y in range(1, top//2+1):
        assert w[y] == sum(w[r] for r in range(y+1, 2*y+1) if drops[r] == y)
    return top-1


def first_label(x, m):
    while x > m:
        x = step(x)
    return x


def polarize(n):
    labels = {x:first_label(x, 17) for x in range(1 << n, 2 << n)}
    pair = Counter((a, labels[x ^ (1 << j)]) for x, a in labels.items()
                   for j in range(n) if n <= 3*j <= 2*n)
    for a, b in pair:
        if a == b:
            continue
        union = sum(v for (i, j), v in pair.items() if i in (a, b) and j in (a, b))
        assert pair[a, b] == pair[b, a]
        assert union - pair[a, a] - pair[b, b] == 2*pair[a, b]
    return sum(pair.values())


def numerical_factor():
    # Midpoint integration only for the numerical decimal, not a certified enclosure.
    mu, n = 1-log2(3)/2, 100000
    return 2*sum(1-2/pi*asin(sqrt((1-z)/(1-mu*z)))
                 for i in range(n) for z in [(1+(i+.5)/n)/3])/n


if __name__ == "__main__":
    print("Threshold transitions", sum(finite_flow(n) for n in range(2, 11)))
    print("Toggled pairs", sum(polarize(n) for n in range(5, 15)))
    print("Midpoint estimate of twice c", round(numerical_factor(), 12))
