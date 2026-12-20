"""Exhaustive small top-octave counts with a prescribed score strip.

This uses the exact coefficient test 1 < 3^q/2^j <= n for C=1 with
width log2(n), independently of the asymptotic constants of BAND.md.
"""
from collections import Counter


def T(y):
    return (3*y+1)//2 if y & 1 else y//2


def count(limit):
    assert T(1) == 2 and T(2) == 1
    first = {1: 1, 2: 1}
    z = Counter()
    for x in range(1, 1 << limit):
        # The first hit of each state, in increasing order of launches,
        # gives its global least positive ancestor. No later launch can
        # lower it. Each already recorded state has its whole tail known.
        y = x
        while y not in first:
            first[y] = x
            y = T(y)
        assert x == 1 or first[y] < x
        n = x.bit_length()
        if n < 10:
            continue
        y, num, den, bounded = x, 1, 1, True
        t = n+(n-1).bit_length()
        for j in range(1, t+1):
            num *= 3 if y & 1 else 1
            den *= 2
            y = T(y)
            if num <= den:
                break
            assert y > x and first[y] <= x
            bounded &= num <= n*den
            if j == n or j == t:
                z[n, j, "positive"] += 1
                if bounded:
                    z[n, j, "band"] += 1
                    z[n, j, "least"] += int(first[y] == x)
    return tuple((n, j, *(z[n, j, key] for key in ("positive", "band", "least")))
                 for n in range(10, limit+1, 2)
                 for j in (n, n+(n-1).bit_length()))


if __name__ == "__main__":
    assert __debug__
    rows = count(18)
    print("n  target  positive  band  least")
    for row in rows:
        print(*row)
    assert rows[-2:] == ((18, 18, 3768, 1905, 479), (18, 23, 2652, 1012, 229))
