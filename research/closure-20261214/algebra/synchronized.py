"""Replay for SYNCHRONIZED.md. Python 3.10+, standard library only."""
from functools import cache
import sys

from leading import K, member


def T(s):
    return (3*s + 1)//2 if s % 2 else s//2


def shifts(row, g, h):
    return {(a+g, b+h, d) for a, b, d in row}


def children(n):
    for j in range(1, (n - 1).bit_length()):
        m = 1 + (-n) % (1 << j)
        if member(j, m):
            yield j, (n + m - 1) >> j


@cache
def extend(n):
    if n % 3:
        return {(0, 0, n)} if n % 2 == 0 and n > 2 else set()
    row = set()
    for j, d in children(n):
        row ^= shifts(extend(d), 0, j)
    return row


@cache
def Kstar(x):
    row = set()
    n = x
    i = 0
    while n % 2 == 0:
        n = 3*n//2
        i += 1
        row ^= shifts(extend(n), i, 0)
    flat = set()
    for g, h, d in row:
        assert g >= 1 and h >= 1
        flat ^= {d}
    assert flat == (K(x) - {2})
    return row


def lower(y):
    row = set()
    for j, t in children(y):
        if t % 2:
            continue
        k = 0
        while True:
            row ^= shifts(extend(t), -k, j)
            if t % 3:
                break
            t = (t//3)*2
            k += 1
    for g, h, d in row:
        assert d < y and g <= 0 and h >= 1
        assert (d-1) * (1 << h) * 3**(-g) <= (y-1) * 2**(-g)
    return row


@cache
def defect(s):
    assert s % 2
    n = T(s) + 1
    row = set()
    for j, t in [(0, n), *children(n)]:
        if t % 2 == 0 or t % 3:
            continue
        a = 0
        d = t
        while d % 3 == 0:
            d = 2*d//3
            a += 1
        assert 3**(a-1) * (d-1) * 2**j <= 2**(a-1) * s
        if d > 2:
            row ^= {(-a, j, d)}
    return row


def physical(y):
    s = y-1
    row = set()
    q = e = 0
    while s != 1:
        if s % 2:
            terms = shifts(defect(s), q+1, e)
            assert not row & terms  # (11)
            row.update(terms)
            q += 1
        else:
            e += 1
        s = T(s)
    return row, q+e, e


@cache
def J(y):
    row, _, _ = physical(y)
    for g, h, r in lower(y):
        row ^= shifts(J(r), g, h)
    return row


def cutoff_check(y, depth):
    row = set()
    frontier = {(0, 0, y)}
    while frontier:
        row ^= frontier
        nxt = set()
        for g, h, d in frontier:
            if h < depth:
                nxt ^= {term for term in shifts(Kstar(d), g, h) if term[1] <= depth}
        frontier = nxt
    assert row == {term for term in J(y) if term[1] <= depth}


def main(limit):
    times = {}
    n = terms = 0
    for y in range(4, limit+1, 2):
        if y % 3 == 0:
            continue
        n += 1
        _, total, halving = physical(y)
        times[y] = (total, halving)
        H = L = 0
        for r, (t, b) in times.items():
            slack = ((y-1)//(r-1)).bit_length() - 1
            H, L = max(H, b + slack), max(L, t + slack)
        product = J(y).copy()
        terms += len(product)
        for g, h, d in J(y):
            assert g >= 0 and h >= 0 and g+h <= L
            assert (d-1) << h <= 1 << H
            assert 3**g * y <= 2**(g+h) * d
            product ^= shifts(Kstar(d), g, h)
        assert product == {(0, 0, y)}
        cutoff_check(y, 9)
    print("Checked", n, "synchronized rows and", terms, "monomials.")
    print("Verified exact right products and direct paths through E degree 9.")


if __name__ == "__main__":
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 5000)
