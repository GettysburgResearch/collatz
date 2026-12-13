"""Exact rational comparisons in MAXIMUM, no orbit cutoff assumed."""
from collections import Counter
from fractions import Fraction as F


def require(test):
    if not test:
        raise AssertionError("maximum certificate failed")


def negative_counts(cap):
    """Negative odd vertices reaching -1, by sign class and even departures."""
    counts = Counter()
    stack = [(-1, 0)]
    while stack:
        x, r = stack.pop()
        counts[(x - (-1)**r) % 3, r] += 1
        if x % 3 == 0:
            continue
        for gap in range(1, 2 + cap - r):
            p, m = divmod((x << gap) - 1, 3)
            if m or p == -1:
                continue
            require(p < -1 and p % 2 == 1 and 3 * p + 1 == x << gap)
            stack.append((p, r + gap - 1))
    return counts


def certificate():
    cap = 32
    cutoff = 27
    counts = negative_counts(cap)
    z = F(51, 100)
    # lambda = -log2(z) >= 24/25. Bound (2/3)**lambda by 17/25.
    require(2**24 * z**25 <= 1)
    require(F(2, 3)**24 <= F(17, 25)**25)
    a = z * (1 + F(17, 25))
    tail = (1 << (cutoff - 1)) * z**(cap + 1) + z * a**(cutoff - 1) / (1 - a)
    w = [sum(n * z**r for (c, r), n in counts.items() if c == j)
         for j in range(3)]
    level1 = z / (1 - z*z)
    level2 = (z + z**5 * level1) / (1 - z**6)
    require(level1 < 1)
    # The order (2, 0, 1) gives the largest sum over a trit cycle.
    require(1 + z**4 * level1 >= level1 + z**2)
    require(1 + z**4 * level1 >= z**2 * level1 + z**4)
    require(sum(w) + tail < F(1583355, 10**6))
    require(z * w[1] + w[2] + tail < F(931243, 10**6))
    require(level2 * w[1] + w[2] + tail < F(967638, 10**6))
    print("Signed odd vertices:", sum(counts.values()))
    print("Upper bounds rounded up to millionths:",
          [int(v * 10**6) + 1 for v in
           (tail, sum(w) + tail, z * w[1] + w[2] + tail,
            level2 * w[1] + w[2] + tail)])


def check_poles(n):
    # P + 1 = sum over zeros of (3/2)**ones_after / 2**zeros_at_or_after.
    tested = 0
    for d in range(1, n + 1):
        seen = set()
        for image in range(1 << (d - 1)):
            q = image.bit_count()
            x = -1
            for i in range(d):
                bit = (image << 1 >> i) & 1
                x = (3**bit) * x + (bit << i)
            require(x % 2 == 1)
            require((x, q) not in seen)
            seen.add((x, q))
            a, r, b = 0, 0, 0
            for i in reversed(range(d)):
                if (image << 1 >> i) & 1:
                    a += 1
                else:
                    r += 1
                    b += 3**a << (d - a - r)
            require(x + (1 << d) == b)
            tested += 1
    print("Dyadic images checked:", tested)


if __name__ == "__main__":
    certificate()
    check_poles(13)
