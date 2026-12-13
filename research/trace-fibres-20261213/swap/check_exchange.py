"""Compare two independent finite enumerations, including word powers."""
from collections import Counter, defaultdict
from math import gcd


def walk(n, x):
    k = 0
    for _ in range(n):
        b = x % 2
        k += b
        x = ((1 + 2*b)*x + b)//2
    return k, x


def collisions(n):
    """Use T^n(x)+x modulo 2^n+3^k. Each unordered pair gives one cut."""
    M = 2**n
    buckets = defaultdict(list)
    for x in range(M):
        k, y = walk(n, x)
        if k and 3**k < M:
            buckets[k, (x+y) % (M+3**k)].append((x, y))
    cuts = Counter()
    for (k, _), pairs in buckets.items():
        d, b = M-3**k, M+3**k
        for i, (x, y) in enumerate(pairs):
            for z, w in pairs[:i]:
                t = (x+y-z-w)//b
                c = z + M*t - x
                assert c
                if c < 0:
                    u, v, c = z, w, -c
                else:
                    u, v = x, y
                assert walk(n, u+c) == (k, v-c)
                a = d*u + M*(v-u-c)
                assert a > 0
                cuts[k, a, c] += 1
    return cuts


def words(n):
    """Enumerate all binary words of length 2n as two affine maps."""
    table = defaultdict(list)
    for mask in range(2**n):
        k, C = 0, 0
        for i in range(n):
            if mask >> i & 1:
                k += 1
                C = 3*C + 2**i
        if k and 3**k < 2**n:
            table[k].append(C)
    cuts = Counter()
    for k, values in table.items():
        M, B = 2**n, 3**k
        for C in values:
            for F in values:
                # 2^n Y = 3^k X + C, 2^n X = 3^k Y + F
                num = B*C + M*F
                den = M**2 - B**2
                if (M-B) % (den//gcd(num, den)):
                    continue
                if C > F:
                    assert (C-F) % (M+B) == 0
                    cuts[k, num//(M+B), (C-F)//(M+B)] += 1
    return cuts


if __name__ == "__main__":
    total = units = 0
    for n in range(1, 13):
        cuts = collisions(n)
        assert cuts == words(n)
        assert all(t == 1 for t in cuts.values())
        total += len(cuts)
        units += sum(c == 1 for k, a, c in cuts)
    print(f"n=1..12, {total} rooted exchanges, {units} unit exchanges")
