"""Elementary finite checks for ANCESTORS.md and ROWS.md."""

from fractions import Fraction
from collections import Counter
from math import comb


def require(value):
    if not value:
        raise AssertionError("incoming path check failed")


def step(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def table(J):
    size = 3**J
    full = bytearray(size)
    crossings = bytearray(size)
    later = Fraction()
    for t in range(1, J + 1):
        for word in range(1, 1 << t):
            q = word.bit_count()
            if 3**q < 2**t:
                continue
            B = 0
            for i in range(t):
                e = (word >> i) & 1
                B = 3**e * B + (e << i)
            modulus = 3**q
            first = all(3**((word >> i).bit_count()) < 2**(t - i)
                        for i in range(1, t))
            if first and t > 1:
                later += Fraction(1, modulus)
            for y in range(B * pow(2**t, -1, modulus) % modulus, size, modulus):
                full[y] = 1
                if first:
                    crossings[y] = 1
    require(full == crossings and later <= Fraction(1, 4))
    theta = Fraction(sum(full[1::3]), size // 3)
    require(not any(full[0::3]) and all(full[2::3]))
    require(Fraction(1, 3) <= theta <= Fraction(3, 4))
    for i in range(13):
        counts = Counter((p, full[(y + 2**i) % size]) for y, p in enumerate(full))
        require(counts[1, 0] == counts[0, 1] == size // 3)
        require(counts[1, 1] == theta * size / 3)
        require(counts[0, 0] == (1 - theta) * size / 3)
    mass3 = 2 * (1 - theta + theta**2) / 9
    rest = theta * (1 - theta) / 3
    mean = (1 + theta) / 3
    require(mass3 + rest == mean * (1 - mean))
    require(4 * (Fraction(3, 4) * mass3 + rest / 2) == Fraction(2, 3))
    print("deadline", J, "theta", theta, "success", mean)
    return full


def direct(J, residues):
    # In increasing launch order, a prior arrival decides existence.
    hit = set()
    for x in range(1, 1 << 16):
        if x >= 1 << 15:
            require((x in hit) == bool(residues[x % len(residues)]))
        y = x
        for _ in range(J):
            y = step(y)
            if y < 1 << 16:
                hit.add(y)


def rows(n, d):
    k = n - d
    q = min(s for s in range(k + 1) if 3**s > 2**k)
    counts = Counter()
    for x in range(1 << n, 2 << n):
        v = x
        odds = 0
        for j in range(k):
            odds += v % 2
            v = step(v)
            if 3**odds <= 2**(j + 1):
                break
        else:
            if odds == q:
                require(x < v < 8 << n)
                counts[v % 2**d] += 1
    require(len(counts) == 2**d and len(set(counts.values())) == 1)
    require(k * counts[0] >= comb(k, q))


if __name__ == "__main__":
    for horizon in (3, 6, 9):
        direct(horizon, table(horizon))
    for bits in range(8, 13):
        for low in range(bits):
            rows(bits, low)
    print("checked 3 ordinary octaves and all rows in 50 length pairs")
