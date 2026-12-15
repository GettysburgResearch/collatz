"""Direct finite checks for LEADING.md. Python 3.10+, no dependencies."""

from functools import cache
import sys


@cache
def member(grade, m):
    while m != 1:
        if m > (1 << grade):
            return False
        if m % 2:
            m = (3 * m - 1) // 2
        else:
            grade -= 1
            m //= 2
    return grade == 0


@cache
def expand(n):
    """Triangular elimination of multiples of 3, keeping the free symbol at 2."""
    if n % 3:
        return frozenset([n] if n % 2 == 0 else [])
    row = set()
    for j in range(1, (n - 1).bit_length()):
        m = 1 + (-n) % (1 << j)
        if member(j, m):
            d = (n + m - 1) >> j
            assert 2 <= d < n
            row ^= expand(d)
    return frozenset(row)


def K(n):
    row = set()
    while n % 2 == 0:
        n = 3 * (n // 2)
        row ^= expand(n)
    return row


def branch(n):
    p = n
    a = 0
    while p % 2 == 0:
        p = 3 * (p // 2)
        a += 1
    if p % 4 == 1:
        if a == 1:
            return None
        p //= 3
    return (p + 1) // 2


def preimages(y):
    assert y % 6 == 2
    b = 2 * y - 1
    k = 0
    while b % 3 == 0:
        k += 1
        b //= 3
    x = b << k
    return (x, 2 * x) if x % 3 == 2 else (2 * x, x)


def psi(y):
    return preimages(y)[0]


def project(n):
    if n % 6 == 2:
        return n
    y = branch(n)
    return psi(y) if y is not None else None


def L(y):
    row = set()
    for d in K(psi(y)):
        z = project(d)
        if z is not None:
            row ^= {z}
    return row


def main(limit):
    checked = 0
    counts = [0, 0]
    for n in range(2, limit + 1, 2):
        if n % 3 == 0:
            continue
        y = branch(n)
        row = K(n)
        checked += 1
        if y is None:
            assert n % 8 == 6 and not row
        else:
            assert n % 8 != 6 and y in row
            assert n in preimages(y)
            assert all(4 * d <= y + 3 for d in row - {y})
        if n % 6 != 2:
            continue
        x, twin = preimages(n)
        assert x % 6 == 2 and twin % 6 == 4
        assert branch(x) == branch(twin) == n
        assert K(x) == K(twin)
        reduced = L(n)
        assert n in reduced
        assert all(2 * z <= n + 2 and z < n for z in reduced - {n})
        if n % 24 != 14:
            assert all(32 * (z - 2) <= n - 2 for z in reduced - {n})
        counts[bool(reduced - {n})] += 1
    print(f"Checked {checked} original rows and {sum(counts)} rows of L.")
    print(f"{counts[1]} rows of L had a nonzero lower term.")


if __name__ == "__main__":
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 100_000)
