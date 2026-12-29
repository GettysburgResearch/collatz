"""Compare the product restriction in Edits §4 with actual raw choices."""

from collections import Counter
from math import isqrt


def raw(x, r, bound):
    todo = [(x, 0, 0, 0)]
    out = set()
    while todo:
        v, t, k, q = todo.pop()
        if t == r:
            out.add((v, q))
        elif v % 2:
            todo.append((3*v+1, t, k, q+1))
        else:
            todo.append((v//2, t+1, k, q))
            if (k+1)*(t+1+k+1) <= bound:
                todo.append((3*v+1, t, k+1, q+1))
    return out


def rectangle(x, r, h, k):
    paths = {(x, 0, 0)}
    for t in range(1, r+1):
        following = set()
        for z, p, spent in paths:
            p += z % 2
            y = (3*z+1)//2 if z % 2 else z//2
            for fee in range(1+(k-spent if t <= h else 0)):
                following.add((y, p+2*fee, spent+fee))
                y = 9*y+2
        paths = following
    return {(y, p) for y, p, _ in paths}


def run():
    counts = Counter()
    for r in range(1, 9):
        for x in range(2**r, 2**(r+1)):
            for b in (1, 2, 3, 5, 8, 13, 18):
                allowed = set()
                covered = set()
                for k in range(1, isqrt(b)+1):
                    h = min(r, b//k-k)
                    allowed.update(rectangle(x, r, h, k))
                    upper = 1 << (k-1).bit_length()
                    covered.update(rectangle(x, r, (2*b+upper-1)//upper, upper))
                assert allowed == raw(x, r, b)
                assert allowed <= covered

                shifted = raw(x+2**r, r, b)
                assert shifted == {(y+3**p, p) for y, p in allowed}
                counts[len(allowed) > 1] += 1
    assert counts[False] and counts[True]
    print(f"PASS {sum(counts.values())} product budgets, {counts[True]} unmerged")


if __name__ == "__main__":
    run()
