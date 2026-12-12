"""Direct cyclic-word tests for ORDER.md. No cycle search is involved."""
from itertools import product
from math import gcd
from random import Random


def check(a, h):
    p = len(a)
    g = gcd(p, h)
    r = p//g
    bad = [i for i in range(p) if a[i] != a[(i+h)%p]]
    alphabet = {a[(i+s)%p] for i in bad for s in (0, h)}
    assert len(alphabet) <= 2*len(bad)
    tested = 0
    for width in range(g, p+1, g):
        m = next(m for m in range(1, r) if min((m*h)%p, (-m*h)%p) <= width)
        d = min((m*h)%p, (-m*h)%p)
        assert 0 < d <= width
        sign = 1 if m*h%p == d else -1
        for s in range(0, p, width):
            used = set()
            for t in range(s, min(s+width, p)):
                if a[t] == a[(t+d)%p]:
                    continue
                offset = 0 if sign == 1 else d
                path = [(t+offset+j*h)%p for j in range(m+1)]
                hits = [j for j in path[:-1] if j in bad]
                assert hits and not used.intersection(hits)
                used.update(hits)
                assert a[t] in alphabet and a[(t+d)%p] in alphabet
            assert len(used) <= len(bad)
        tested += 1
    return tested


if __name__ == "__main__":
    total = sum(check(a, h) for p in range(2, 8)
                for a in product((1, 2, 1000003), repeat=p)
                for h in range(1, p))
    rng = Random(19)
    for p in (32, 63, 127, 240, 277):
        for _ in range(7):
            a = [rng.choice((1, 3, 5, 10**50)) for _ in range(p)]
            total += check(a, rng.randrange(1, p))
    print(f"Checked {total} cyclic word, shift and width triples.")
