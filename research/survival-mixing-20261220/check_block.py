"""Exhaustive finite diagnostics for BLOCK, FLOOR and the CLOCK update.

Use ordinary launches below each input bound. Traverse the whole inverse
tree, including non-units for the deadline and height tests. A separate
implementation of the synchronous update checks each resulting minimum.
"""
from collections import Counter
from functools import lru_cache

from check_pairs import predecessor, step, walk


def update(y, old, t):
    """One more inverse step, comparing to the optimizer at t-1."""
    x, q = old
    best = 2*x, q
    power = 3
    while power <= 2*x:
        z, c = divmod(2*x, power)
        # Only odd unit launches can improve the best even candidate.
        if 0 < 3*c <= power and z % 2 and z % 3:
            end, n = walk(z, t)
            if end == y and n > q and 3**(n-q) == power:
                best = z, n
        power *= 3
    return best


@lru_cache(None)
def tree(Y, m):
    # State is (launch, number of odd steps, 3 to that power).
    layer = [(Y, 0, 1)]
    starts, minima = [(Y, 0)], [Y]
    for t in range(1, m+5):
        layer = ([(2*x, q, p) for x, q, p in layer] +
                 [((2*x-1)//3, q+1, 3*p) for x, q, p in layer if x % 3 == 2])
        minima.append(min(x for x, q, p in layer))
        _, x, q = min((x*p, x, q) for x, q, p in layer if x % 3)
        assert update(Y, starts[-1], t) == (x, q)
        starts.append((x, q))
    return tuple(x for x, _ in starts), min(minima[:m+1]), tuple(minima[:m+1])


def census(n, k):
    m = n+k
    counts = Counter()
    example = {}
    for y in range(3, 1 << n, 2):
        Y = y
        for _ in range(m):
            Y = step(Y)
            if Y <= y:
                break
        else:
            counts["growth"] += 1
            assert Y % 3
            starts, low, mins = tree(Y, m)
            # FLOOR(2), with r=0, P=2, D=256.
            if all(256*a >= y*(1+min(i,m-i))**2 for i, a in enumerate(mins)):
                counts["floor"] += 1
            if low < y:
                continue
            assert low == y
            counts["deadline"] += 1
            if y % 9 not in (1, 4, 5, 7):
                continue
            z, b = predecessor(y)
            assert (z > y and walk(z, b) == (y, 1)
                    and b == {1: 2, 4: 2, 5: 3, 7: 4}[y % 9])
            block = tuple(y << i for i in range(b)) + (z,)
            if starts[m:m+b+1] == block:
                counts[y % 9] += 1
                counts["block"] += 1
                example.setdefault(y % 9, y)
                if y % 9 == 5:
                    a = (2*y-1)//3
                    assert 0 < a < y and a % 3 == 0 and step(a) == y
    print(n, m, *(counts[x] for x in ("growth", "floor", "deadline", "block", 1, 4, 5, 7)),
          "first", [example.get(x) for x in (1, 4, 5, 7)])
    print("distinct endpoints", tree.cache_info().currsize)
    tree.cache_clear()
    return counts


if __name__ == "__main__":
    print("bits horizon growth floor256 deadline block mod1 mod4 mod5 mod7")
    for row in [(10, 0), (14, 0), (14, 3), (16, 0), (16, 4)]:
        assert census(*row)["block"] > 0
