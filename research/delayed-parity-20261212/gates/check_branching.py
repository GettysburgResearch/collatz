"""Exact integer certificate for the fixed-even-count inverse bound."""

from functools import lru_cache

P = 8
MOD = 3**P
UNITS = [i for i in range(MOD) if i % 3]
NUM, DEN = 743, 500
WIDTH = 24
ZEROS = 6
SCALE = NUM**WIDTH


def child(m, e, modulus=MOD):
    """Return the unit residue, or zero if the move is forbidden."""
    b = (m << (1 + e)) + 1
    return b // 3 % modulus if b % 3 == 0 and b % 9 else 0


@lru_cache(None)
def short_word(m, cost, depth):
    if cost == 0:
        return True
    if depth == 0:
        return False
    return any(
        short_word(k, cost - e, depth - 1)
        for e in range(cost + 1)
        if (k := child(m, e, 3**depth))
    )


def lifted_row(a):
    edges = []
    for e in range(1, WIDTH + 1):
        j = child(a, e)
        if j:
            edges.append((NUM ** (WIDTH - e) * DEN**e, j))
    return edges, child(a, 0)


def scaled_transfer(rows, v):
    base = [
        [(sum(w * v[j] for w, j in edges), z) for edges, z in variants]
        for variants in rows
    ]
    h = [0] * MOD
    for _ in range(ZEROS + 1):
        nxt = [0] * MOD
        for i, variants in zip(UNITS, base):
            nxt[i] = min(b + h[z] for b, z in variants)
        h = nxt
    return h


def certificate():
    assert NUM**7 > 16 * DEN**7
    for i in range(3**4):
        if i % 3:
            for s in range(9, 33):
                assert short_word(i, s, 3)
    rows = [[lifted_row(i + j * MOD) for j in range(3)] for i in UNITS]
    v = [10**12 * int(i % 3 != 0) for i in range(MOD)]
    for _ in range(16):
        v = [h // SCALE for h in scaled_transfer(rows, v)]
    lo, hi = min(v[i] for i in UNITS), max(v)
    assert lo > 0 and 10 * lo > hi
    h = scaled_transfer(rows, v)
    margin = min(h[i] - SCALE * v[i] for i in UNITS)
    assert margin > 0
    print("unit weights", len(UNITS), lo, hi)
    print("minimum scaled slack", margin)


def upper_certificate():
    p, q, width, modulus = 139, 100, 60, 3**5
    units = [i for i in range(modulus) if i % 3]
    scale = 5 * p**width * (p - q)
    tail = 4 * q ** (width + 1)

    def row(a):
        return [(4 * p ** (width - e) * q**e * (p - q), j)
                for e in range(width + 1) if (j := child(a, e, modulus))]

    rows = [[row(i + j * modulus) for j in range(3)] for i in units]
    v = [10**12 * int(i % 3 != 0) for i in range(modulus)]
    for iteration in range(18):
        h = [0] * modulus
        for i, variants in zip(units, rows):
            h[i] = (tail * max(v) +
                    max(sum(w * v[j] for w, j in edges) for edges in variants))
        if iteration < 17:
            v = [(x + scale - 1) // scale for x in h]
    assert min(v[i] for i in units) > 0
    assert min(scale * v[i] - h[i] for i in units) > 0
    assert 139**12 * 5**7 < 2**8 * 100**12 * 4**7
    assert 149**7 > 2**4 * 100**7
    print("upper unit weights", len(units), min(v[i] for i in units), max(v))


if __name__ == "__main__":
    certificate()
    upper_certificate()
