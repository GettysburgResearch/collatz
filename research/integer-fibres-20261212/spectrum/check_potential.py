"""Compare the two-arm recursion against direct binary cylinders."""
from collections import Counter
from fractions import Fraction


def successors(k, c):
    if c % 2 == 0:
        return (k, c//2), (k, (3*c+1-3**k)//2)
    return ((k+1, (3*c+1)//2),
            (k-1, (c-3**(k-1))//2) if k else (1, (1-3*c)//2))


def advance(row):
    after = Counter()
    for (k, c), weight in row.items():
        for item in successors(k, c):
            after[item] += weight
    for p in (1, 2):
        prev = sum(k**p * w for (k, c), w in row.items())
        curr = sum(k**p * w for (k, c), w in after.items())
        active = sum(w for (k, c), w in row.items()
                     if c % 2 and (p == 2 or not k))
        assert curr == 2*(prev+active)
    return after


def direct(t, k, c):
    out = Counter()
    for x in range(2**t):
        u, v = x, 3**k*x+c
        gap = k
        for _ in range(t):
            gap += (v % 2)-(u % 2)
            u = (3*u+1)//2 if u % 2 else u//2
            v = (3*v+1)//2 if v % 2 else v//2
            if gap < 0:
                u, v, gap = v, u, -gap
        out[gap, v-3**gap*u] += 1
    return out


def finite(k, c, t):
    row = Counter({(k, c): 1})
    for i in range(t+1):
        if i <= 11:
            assert direct(i, k, c) == row
        if i < t:
            row = advance(row)
    return Fraction(sum(i*w for (i, _), w in row.items()), 2**t)


if __name__ == "__main__":
    for k in range(4):
        for c in range(-6, 7):
            finite(k, c, 11)
    print("direct binary prefix checks", 4*13*(2**12-1))
    for k, c in ((0, 1), (1, 0), (0, 2), (0, 3)):
        print(f"E K_20 for ({k},{c}) =", finite(k, c, 20))
