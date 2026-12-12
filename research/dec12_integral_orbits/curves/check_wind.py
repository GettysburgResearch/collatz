"""Exact finite controls for THRESHOLDS. Run with Python 3.11+."""
from math import gcd


def step(k, m):
    v = 3*k // 2
    return ((v+1)//2, 1) if v > 2*m else (v, 0)


def circuits(m):
    used = set()
    found = []
    for x in range(m+1, 2*m+1):
        path = {}
        b = 0
        while x not in used and x not in path:
            path[x] = b
            x, delta = step(x, m)
            b += delta
            assert m < x <= 2*m
        if x in path:
            found.append((set(list(path)[list(path).index(x):]), b - path[x]))
        used.update(path)
    q, b = len(found[0][0]), found[0][1]
    assert gcd(q, b) == 1
    assert all(len(tr) == q and t == b for tr, t in found)
    return q, b, found


def precision():
    changes = 0
    q, b, _ = circuits(3)
    for m in range(3, 1024):
        t, a, c = circuits(m+1)
        det = a*q - b*t
        if det:
            changes += 1
            assert det == (-1)**m
            assert all(2*m+2-m%2 in orbit for orbit, _ in c)
        q, b = t, a
    return changes


def synthetic():
    # Gap equations alone, omitting integration to tags and admissible
    # positive labels. Both determinant alternatives can genuinely occur.
    total = [0, 0]
    for p, e in ((3, 2), (5, 3), (17, 10), (29, 17), (41, 24), (94, 55)):
        for last in range(p, 1100):
            d = [0]*p
            d[-1] = last
            r = p-1
            for _ in range(p-1):
                t = (r-e) % p
                d[t] = ((2 if t < r else 4)*d[r]+1)//3
                r = t
            if any(i >= j for i, j in zip(d, d[1:]+[2*d[0]])):
                continue
            c = [2**(1+(i+e >= p))*d[(i+e) % p]-3*d[i] for i in range(p)]
            if c[0] > 0 or not 2 <= c[-1] <= 3:
                continue
            assert all(-1 <= x <= 1 for x in c[:-1])
            lo, hi = (last+1)//2, 2*(d[0]//2)
            assert lo <= hi
            for m in range(lo, hi+1):
                q, b, cs = circuits(m)
                det = q*e-p*b
                assert det in (0, 1)
                total[det] += 1
                for orbit, _ in cs:
                    assert det == (last+1 in orbit)
                    for i, x in enumerate(d):
                        y = d[(i+e) % p]
                        for k in orbit:
                            f, w = step(k, m)
                            bad = (c[i] >= 2 and k == x+1)
                            assert (x < k) == (y < f)+w-(i+e >= p)+bad
    assert min(total) > 0
    return total


if __name__ == "__main__":
    print("Rotation changes through 1024:", precision())
    print("Synthetic gap tests by determinant:", synthetic())
