"""Finite identities behind BRIDGES.md, no simulation of a limiting law."""
from collections import Counter
from itertools import product
from math import comb


def forward(x, n):
    out = []
    for _ in range(n):
        out.append(x & 1)
        x = (3*x+1)//2 if x & 1 else x//2
    return x, tuple(reversed(out))


def strict(w):
    score = 0
    for b in w:
        score += 22-35*b
        if score <= 0:
            return False
    return True


def visit(z, w):
    x = z
    for b in w:
        if b:
            if x % 3 != 2:
                return None
            x = (2*x-1)//3
        else:
            x *= 2
    return x


def checks(n):
    for q in range(1, n+1):
        if 22*n <= 35*q:
            continue
        words = [w for w in product((0, 1), repeat=n)
                 if sum(w) == q and strict(w)]
        swapped = Counter()
        for w in product((0, 1), repeat=n-1):
            if sum(w) != q-1:
                continue
            for j in range(n):
                v = list(w) + [1]
                v[j], v[-1] = v[-1], v[j]
                swapped[tuple(v)] += 1
        assert len(swapped) == comb(n, q) and set(swapped.values()) == {q}
        for z in (1, 5, 7, 11, 13, 23):
            origins = {}
            for word in words:
                x = visit(z, word)
                if x is not None:
                    assert x not in origins and forward(x, n) == (z, word)
                    origins[x] = word
            for m in (1, 3, 5, 9):
                before = Counter()
                for w in product((0, 1), repeat=n-1):
                    if sum(w) != q-1 or not strict(w):
                        continue
                    y = visit(z, w)
                    if y is not None and y % 3 == 2:
                        before[(2*y-1) % (3*m)//3] += 1
                assert before == Counter(x % m for x in origins if x & 1)
                # One residue modulo m*2^r per source class and forward word.
                for r in range(1, n+1):
                    s = {}
                    for x, w in origins.items():
                        k = (x % m, w[-r:])
                        assert s.setdefault(k, x % (m << r)) == x % (m << r)


if __name__ == "__main__":
    for n in range(2, 12):
        checks(n)
    print("Checked strict origins, last odd condition, bridge swap and CRT through 11 bits.")
