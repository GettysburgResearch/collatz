"""Small angular cells. Uses no limiting estimates."""
from collections import Counter, defaultdict
from math import erfc, sqrt


def table(n, b):
    q = 3**n
    u = 1
    ans = []
    for _ in range(2 * q // 3):
        v = u if u % 2 else u + q
        word = []
        t = 0
        if n == b:
            label = v
        for i in range(n - 1, -1, -1):
            v += 3**i
            h = (v & -v).bit_length() - 1
            v >>= h
            word.append(h)
            t += h
            if i == b:
                label = v
        assert v > 0 and v % 2 == 1
        r = u * pow(2, -t, q) % q
        w = v
        for i, g in enumerate(reversed(word)):
            w = (w << g) - 3**i
        assert w == (u if u % 2 else u + q)
        ans.append((t, r, label))
        u = 2 * u % q
    assert u == 1
    return ans


def check(n, b, shifts):
    rows = table(n, b)
    size = len(rows)
    q = 3**n
    positions = defaultdict(Counter)
    for t, r, label in rows:
        for i in range(shifts):
            positions[-r * pow(2, -i, q) % q][i, label] += 1
    wrong = clash = 0
    for count in positions.values():
        a = sum(count.values())
        wrong += a - max(count.values())
        clash += a*a - sum(v*v for v in count.values())
    assert wrong**2 <= len(positions) * clash
    if n <= 8:
        # Check the raw shift count independently of the grouping by r.
        bound = max(t for t, _, _ in rows) + shifts
        direct = 0
        for j in range(-bound, bound + 1):
            for x, (t, _, label) in enumerate(rows):
                t1, _, label1 = rows[(x+j) % size]
                d = t1-t-j
                if d != 0 or label != label1:
                    direct += max(0, shifts-abs(d))
        assert direct == clash
    j = round(sqrt(n))
    hit = off = 0
    for x, (t, _, label) in enumerate(rows):
        t1, _, label1 = rows[(x+j) % size]
        if t1 == t + j:
            hit += 1
            off += label != label1
    return (n, b, size, len(positions), wrong, clash,
            round(hit/size, 6), round(off/size, 6), round(erfc(j/sqrt(8*n)), 6))


if __name__ == "__main__":
    print("n b units images errors incompatible tie off_diagonal profile")
    for depth in range(1, 13):
        print(*check(depth, depth//3, 3))
