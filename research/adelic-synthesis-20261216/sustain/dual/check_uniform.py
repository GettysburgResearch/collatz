"""Exact finite identities for UNIFORM.md. No asymptotic inference."""
from collections import defaultdict
from fractions import Fraction
from random import Random


def path(x, n):
    out = [(x, 0)]
    p = 0
    for _ in range(n):
        u = x % 2
        x = ((3 if u else 1)*x + u)//2
        p += u
        out.append((x, p))
    return out


def reverse(left, right):
    assert left[-1] == right[-1] and left[-2] != right[-2]
    n = len(left)-1
    assert 0 < abs(left[0][0] - right[0][0]) < (1 << n)
    a = b = f = 0
    w = [Fraction(0)]
    odd = [0]
    starts = []
    groups = 0
    for i in range(n):
        x, p = left[n-1-i]
        y, q = right[n-1-i]
        u, v = x % 2, y % 2
        if a == b and u != v:
            starts.append(i)
        f = 2*f + 3**a*u - 3**b*v
        a += u
        b += v
        assert f == 3**b*y - 3**a*x
        odd.append(a)
        w.append(Fraction(f, 1 << (i+1)))
        assert (a == b) == (p == q)
        if a != b:
            continue
        assert f and f % 3**a == 0
        if u == v:
            assert w[-1] == w[-2]
            continue
        t = i+1
        for s in starts:  # all consecutive groups ending at this return
            z = w[t] - w[s]
            assert z.denominator == (1 << t)
            aa = z * (1 << t) / 3**odd[s]
            assert aa.denominator == 1 and aa.numerator % 2
            assert abs(aa) <= 2*3**(t-s)
            groups += 1
    assert a == b and starts and starts[0] == 0
    return groups, len(starts)


def test():
    total = groups = most = 0
    for n in range(1, 11):
        h = 1 << n
        rows = [path(x, n) for x in range(h)]
        counts = [[p for x, p in row] for row in rows]
        # Parities through n steps have period 2^n, including after a shift.
        for d in range(h):
            drift = 0
            for a, b in zip(counts, counts[d:] + counts[:d]):
                drift += abs(a[-1] - b[-1])
                for j in range(1, n+1):
                    drift -= a[j-1] == b[j-1] and a[j] != b[j]
            assert drift == 0
        ends = defaultdict(list)
        for row in rows:
            for prev in ends[row[-1]]:
                if prev[-2] == row[-2]:
                    continue
                g, j = reverse(prev, row)
                groups += g
                most = max(most, j)
                total += 1
            ends[row[-1]].append(row)
    print(f"periods through 10, {total} first mergers, {groups} groups, max J {most}")
    rng = Random(12703)
    # Larger examples with signed starts and differences of both signs.
    # Sample a pair inside a common terminal bucket.
    rows = {}
    for _ in range(10000):
        row = path(rng.randrange(-(1 << 40), 1 << 40), 256)
        prev = rows.get(row[-1])
        rows[row[-1]] = row
        if prev is None or prev[0] == row[0]:
            continue
        t = next(i for i in range(1, len(row)) if prev[i] == row[i])
        g, j = reverse(prev[:t+1], row[:t+1])
        groups += g
        most = max(most, j)
        total += 1
    assert most >= 8
    print(f"including signed samples: {total} first mergers, {groups} groups, max J {most}")


if __name__ == "__main__":
    test()
