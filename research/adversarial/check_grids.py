"""Finite algebra in Grids.md. Integer operations only, no asymptotic checks."""
from itertools import product
from math import gcd


def data(word):
    """F_word(x) = (3^q x + c) / 2^t."""
    q = c = 0
    for i, bit in enumerate(word):
        if bit:
            q += 1
            c = 3*c + (1 << i)
    return q, c


def advance(n, h, bit):
    assert n % 2 == bit
    if bit:
        assert h > 0
        return (n + 3**(h-1)) // 2, h-1
    return n // 2, h


def verify(word, z):
    t = len(word)
    q, c = data(word)
    num = (z << t) - c
    n, h = num, q
    mark = 3**q
    for j, bit in enumerate(word):
        if not bit:
            mark += (1 << j) * 3**h
        n, h = advance(n, h, bit)
        assert ((n + 3**h) << (j+1)) == num + mark
    assert (n, h) == (z, 0)
    assert mark == c + (1 << t)
    return num


def rotations(word):
    """The floor relative to the straight line depends only on bit counts."""
    n = len(word)
    q = sum(word)
    best = min(range(n), key=lambda i: n*sum(word[:i]) - i*q)
    w = word[best:] + word[:best]
    assert all(n*sum(w[:i]) >= i*q for i in range(n + 1))


def residues(d, a, m, r, z):
    width = 2*3**(a-1) if a else 0
    h = 7 + (m-1) + 4 + a
    quota = (0, 1)*(m-1)
    tail = (1,)*(a-1) + ((1,) if a else ()) + (0,)*(width-1)
    t = d + 7 + len(quota) + 7 + len(tail)
    prefixes = []
    for prefix in product((0, 1), repeat=d):
        ones, c = data(prefix)
        c *= 3**(h-ones)
        if ((z << t) - c - r) % (1 << d) == 0:
            prefixes.append(prefix)
    assert len(prefixes) == 1
    head = prefixes[0] + (1,)*7
    count = 4 - sum(prefixes[0])
    middle = (1,)*count + (0,)*(7-count)
    tails = []
    for i in range(max(width, 1)):
        suffix = ((1,)*(a-1) + (0,)*i + (1,) + (0,)*(width-i-1)
                  if a else ())
        _, c = data(head + quota + middle + suffix)
        if ((z << t) - c - r) % 3**a == 0:
            tails.append(suffix)
    assert len(tails) == 1
    fixed = middle + tails[0]
    # Select the orientations by dynamic union of attainable residues.
    reached = {0: ()}
    for i in range(m-1):
        updated = {}
        for prefix in reached.values():
            for pair in ((0, 1), (1, 0)):
                w = prefix + pair
                _, c = data(head + w + quota[len(w):] + fixed)
                updated[((z << t) - c) % m] = w
        assert len(updated) >= min(m, len(reached) + 1)
        reached = updated
    word = head + reached[r % m] + fixed
    assert len(word) == t and sum(word) == h
    n = verify(word, z)
    assert (n - r) % ((1 << d)*3**a*m) == 0


if __name__ == "__main__":
    total = 0
    for size in range(1, 14):
        for word in product((0, 1), repeat=size):
            rotations(word)
            for z in (-5, 0, 1, 17):
                verify(word, z)
                total += 1
    print("inverse paths:", total)
    total = 0
    for d, a, m in ((0, 0, 1), (3, 0, 5), (3, 2, 1), (3, 2, 5),
                    (1, 3, 7), (0, 3, 11), (0, 1, 25)):
        assert gcd(m, 6) == 1
        for r in range((1 << d)*3**a*m):
            z = 300 if a and r % 3 else 301
            residues(d, a, m, r, z)
            total += 1
    print("combined residue choices:", total)
