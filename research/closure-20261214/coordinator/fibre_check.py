"""Finite word, residue refinement and signed crossing identities."""
from itertools import product
from math import prod


def digit(w):
    d = q = 0
    for bit in w:
        d = d*2 + bit*3**q
        q += bit
    return d, q


def columns(n):
    seen = set()
    for w in product((0, 1), repeat=n):
        d, q = digit(w)
        assert (q, d % (1 << n)) not in seen
        seen.add((q, d % (1 << n)))
        assert d.bit_count() <= q*q
        assert not d or d % (1 << n)
    assert len(seen) == 1 << n


def refine(n):
    # Observe all even-position bits. The last possible unknown
    # digit has factor two, before residue refinement.
    assert n >= 4 and n % 2 == 0
    cells = {}
    m = 1 << n
    delta = abs(digit((1, 0, 0, 0))[0]-digit((0, 0, 1, 0))[0])
    assert delta == 6
    for w in product((0, 1), repeat=n):
        d, q = digit(w)
        key = (w[1::2], q, d % delta)
        v = d//delta
        cell = cells.setdefault(key, set())
        assert v % m not in cell
        cell.add(v % m)
    assert any(v+1 in a for a in cells.values() for v in a)
    # Equivalent to mean log list size > n*(1-gamma/2).
    passes = prod(len(a)**len(a) for a in cells.values()) * 3**(n*m//2) > 2**(n*m)
    print("L, cells, clears entropy condition", n, len(cells), passes)
    return passes


def signed(n):
    counts = [0, 0]
    for w in product((0, 1), repeat=n):
        if not w[-1]:
            continue
        d, q = digit(w)
        for x in [1, 3, 5, 11, 101]:
            p = (1 << n)*x-d
            assert p % 2
            counts[int(p < 0)] += 1
            assert (p > 0) == (d < (1 << n)*x)
            a = p
            left = q
            for e in reversed(w):
                assert a % 2 == e
                left -= e
                a = (a+e*3**left)//2
            assert a == x and left == 0
    assert all(counts)
    print("signed inversions, positive / negative", *counts)


if __name__ == "__main__":
    equal_cells = {7: 1, 6: 2, 2: 8, 1: 125, 0: 4}
    assert sum(n*3**e for e, n in equal_cells.items()) == 4096
    assert sum(e*n*3**e for e, n in equal_cells.items()) == 24576
    columns(14)
    for n in (4, 6, 8, 10, 12):
        refine(n)
    assert refine(14)
    signed(13)
