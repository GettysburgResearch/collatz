"""Finite controls for the exact recursions used in FOURIER.md."""

from collections import defaultdict
from fractions import Fraction as F


def need(p):
    if not p:
        raise ArithmeticError("strict-cell check failed")


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def label(x, t):
    h = 0
    for _ in range(t):
        h += x % 2
        x = step(x)
    return h, x


def trit(x):
    return 3 * (x % 3 == 2) - 1


def scale(t, k):
    return F(1 << t, 3**k)


def value(b):
    return 1 + b + 2 * b * b


def row(z, t, cells):
    terms = defaultdict(F)
    for h, starts in cells.items():
        R = scale(t, h)
        for x in starts:
            need(label(x, t) == (h, z))
            terms[h] += value(z - x / R) / R
    return terms


def check_cells(z, n):
    """Compare the precursors to the heat, trit, edge and deletion terms."""
    cells = {0: [z]}
    thresholds = (F(3, 2), F(4), F(7), F(20))
    net = {q: F(0) for q in thresholds}
    prev = row(z, 0, cells)
    cuts = edges = discarded = 0
    for t in range(n):
        ext = defaultdict(list)
        corr = defaultdict(F)
        for k, old in cells.items():
            R = scale(t, k)
            for x in old:
                ext[k].append(2 * x)
                w = value(z - x / R)
                corr[k + 1] += trit(x) * w / (2 * R)
                if x % 3 == 2:
                    ext[k + 1].append((2 * x - 1) // 3)
                    w1 = value(z - (x - F(1, 2)) / R)
                    corr[k + 1] += 3 * (w1 - w) / (2 * R)
                    edges += 1
        # Require positive score at the full length for slope 3/5.
        for k in list(ext):
            if 5 * k >= 3 * (t + 1):
                discarded += len(ext[k])
                del ext[k]
                corr[k] = -(prev.get(k, 0) + prev.get(k - 1, 0)) / 2
        cur = row(z, t + 1, ext)
        for k in range(t + 2):
            heat = F(prev.get(k, 0) + prev.get(k - 1, 0), 2)
            need(cur.get(k, 0) == heat + corr.get(k, 0))
        for q in thresholds:
            net[q] += sum(v for k, v in corr.items() if scale(t + 1, k) >= q)
            for k, v in prev.items():
                incoming = int(scale(t + 1, k) >= q) + int(scale(t + 1, k + 1) >= q)
                net[q] += v * (F(incoming, 2) - int(scale(t, k) >= q))
            need(net[q] == sum(v for k, v in cur.items() if scale(t + 1, k) >= q))
            cuts += 1
        prev, cells = cur, ext
    return cuts, edges, discarded


def check_trit(d):
    """Group the lifted block at each low label and subtract one reference."""
    D = 3 << d
    coeff = defaultdict(int)
    for r in range(D):
        q, c = label(r, d)
        need(c <= 4 * 3**q)
        coeff[q, c] += trit(r)
    need(sum(coeff.values()) == 0)
    count = 0
    for b in range(1, 9):
        ref = label(D * b, d + 5)
        direct = defaultdict(int)
        grouped = defaultdict(int)
        for r in range(D):
            q, c = label(r, d)
            need(label(D * b + r, d) == (q, 3**q * 3 * b + c))
            direct[label(D * b + r, d + 5)] += trit(D * b + r)
        for (q, c), v in coeff.items():
            h, y = label(3**q * 3 * b + c, 5)
            grouped[h + q, y] += v
            grouped[ref] -= v
        for key in set(direct) | set(grouped):
            need(direct[key] == grouped[key])
            count += 1
    return count


if __name__ == "__main__":
    totals = [sum(v) for v in zip(*(check_cells(z, 14) for z in range(1, 18)))]
    need(min(totals) > 0)
    print("Exact threshold balances, edges, deletions", totals)
    print("Signed label comparisons", sum(check_trit(d) for d in range(10)))
