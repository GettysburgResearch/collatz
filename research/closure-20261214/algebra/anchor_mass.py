"""Exact finite checks of ANCHOR_MASS.md. All masses use denominator 2^t."""
from collections import defaultdict
from math import comb


def arrival(h, t):
    if h == 0:
        return int(t == 0)
    if t < h or (t-h) % 2:
        return 0
    return h*comb(t, (t+h)//2)//t


def killed(z, n, h):
    # Time t, surplus r, numerator of raw mass and of signed injection.
    pool = [(z, 0)]
    err = defaultdict(int)
    raw = defaultdict(int)
    for i in range(n+1):
        nxt = []
        for x, r in pool:
            raw[i, r] += 3**((i+r)//2)
            if r < h:
                nxt.append((2*x, r-1))
                if x % 3 == 2 and 9*(i+1) > 35*(r+1):
                    nxt.append(((2*x-1)//3, r+1))
        for r in range(-i, min(h, i)+1):
            err[i, r] = raw[i, r] - raw[i-1, r-1]
            if r+1 < h:
                err[i, r] -= raw[i-1, r+1]
        assert raw[i, h] == sum(c*arrival(h-r, i-u)
                                 for (u, r), c in err.items() if c)
        pool = nxt


def forward(x, n):
    yield x, 0, 0
    q = 0
    for t in range(1, n+1):
        b = x % 2
        q += b
        x = (3**b*x+b)//2
        yield x, 2*q-t, 22*t-35*q


def sections(x, n):
    row = list(forward(x, n))
    # True anchor for the finite prefix, split at first D maximum.
    i = max(range(len(row)), key=lambda k: row[k][2])
    suffix = row[i+1:]
    assert all(r > row[i][1] for _, r, _ in suffix)
    h, d = row[i][1:]
    assert all(d > v[2] for v in row[:i])
    assert all(d >= v[2] for v in row[i:])
    assert all(r > 0 for _, r, _ in row[1:]) == (
        i == 0 or all(h-r < h for _, r, _ in row[1:i+1]))
    if not any(y == 1 for y, _, _ in row) or x <= 2:
        return 0
    j = next(k for k, v in enumerate(row) if v[0] == 1)
    assert row[j-2][0] == 4
    a = row[j][1]
    assert row[j-2][1] == a+2
    assert all(r > 0 for _, r, _ in row[1:]) == (
        a > 0 and all(r > 0 for _, r, _ in row[1:j-1]))
    return int(a > 0 and all(r > 0 for _, r, _ in row[1:j-1]))


if __name__ == '__main__':
    for m in range(2, 19):
        for t in range(1, 101):
            u, v = arrival(m-1, t-1), arrival(m+1, t-1)
            assert u+v == arrival(m, t)
            assert 2*m*(t-1)*u == (m-1)*(t+m)*arrival(m, t)
    for target in range(1, 40):
        for h in range(1, 10):
            killed(target, 14, h)
    total = sum(sections(x, 200) for x in range(1, 20001))
    print("killed recurrence and record sections verified, anchors hitting one:", total)

