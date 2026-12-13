"""Exact finite controls and deterministic probes for MERGERS.md.

The probes are illustrations only. Nothing checks asymptotic convergence.
No third-party packages are needed.
"""

from hashlib import shake_256


def require(condition):
    if not condition:
        raise RuntimeError("failed finite identity")


def walk(x, n):
    grade = 0
    for _ in range(n):
        if x & 1:
            x = (3 * x + 1) // 2
            grade += 1
        else:
            x //= 2
    return x, grade


WIDTH = 12
MODULUS = 1 << WIDTH
TABLE = [
    (3**q, y, q)
    for x in range(MODULUS)
    for y, q in (walk(x, WIDTH),)
]


def fast_walk(x, n):
    blocks, tail = divmod(n, WIDTH)
    grade = 0
    for _ in range(blocks):
        high, low = divmod(x, MODULUS)
        slope, offset, q = TABLE[low]
        x = slope * high + offset
        grade += q
    y, q = walk(x, tail)
    return y, grade + q


def check():
    # Every low prefix and two nonzero high tails. The exact
    # identity for all high tails follows from the parity formula.
    for low in range(MODULUS):
        for high in (1, 3**24):
            x = high * MODULUS + low
            require(fast_walk(x, WIDTH) == walk(x, WIDTH))
    for x in range(1, 300):
        for n in (0, 1, 11, 12, 13, 76, 89, 301):
            require(fast_walk(x * x, n) == walk(x * x, n))


def dates(k):
    # X = 2^k. For the early date solve (4/3)^(3n) <= 2^(8k).
    # For the critical date solve (4/3)^n <= 2^(4k).
    def last(a, b):
        def within(n):
            return (1 << (2 * b * n)) <= (3 ** (b * n) << (a * k))

        lo, hi = 0, 16 * k
        require(within(lo) and not within(hi))
        while lo + 1 < hi:
            mid = (lo + hi) // 2
            if within(mid):
                lo = mid
            else:
                hi = mid
        return lo

    return last(8, 3), last(4, 1), 14 * k


def probe(k, size=512):
    stops = dates(k)
    counts = [[0, 0] for _ in stops]
    for i in range(size):
        data = shake_256(f"squares/{k}/{i}".encode()).digest((k + 7) // 8)
        half = 1 << (k - 1)
        v = half + int.from_bytes(data, "big") % half
        x, y = v * v, (v + 1) ** 2
        m = a = b = 0
        for j, n in enumerate(stops):
            x, q = fast_walk(x, n - m)
            y, r = fast_walk(y, n - m)
            m, a, b = n, a + q, b + r
            counts[j][0] += x == y and a == b
            counts[j][1] += x == y
    for j, (counted, state) in enumerate(counts):
        require(0 <= counted <= state <= size)
        if j:
            require(counted >= counts[j - 1][0] and state >= counts[j - 1][1])
    print(k, stops, counts, "out of", size)


if __name__ == "__main__":
    check()
    print("block and direct controls agree")
    print("index bits, dates, [counted, state] pairs for each date")
    for bits in (16, 64, 256, 1024):
        probe(bits)
