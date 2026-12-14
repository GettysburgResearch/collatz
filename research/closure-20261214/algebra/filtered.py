"""Finite checks for FILTERED.md, using leading.py in the same directory."""

from functools import cache
import sys

from leading import K, L, branch, expand, member, preimages, project, psi


def remove_threes(q):
    while q % 3 == 0:
        q = 2 * q // 3
    return q


def gamma(y):
    assert y % 24 == 14
    d = (y + 2) // 4
    if branch(d) is None:
        d = remove_threes((d + 2) // 4)
    return project(d)


def rho(y):
    z = branch(y)
    return min(preimages(z)) if z else y


def ordinary(y):
    return branch(y) or gamma(y)


@cache
def M(y):
    """Free h_A rows for u_y. Also allowed on arbitrary positive even y."""
    row = set()
    for j in range((y - 1).bit_length()):
        m = 1 + (-y) % (1 << (j + 1))
        if member(j, m):
            d = (y + m - 1) >> j
            while True:
                for v in expand(d):
                    w = project(v)
                    if w is not None:
                        row ^= {w}
                if d % 3:
                    break
                d = 2 * d // 3
    return frozenset(row)


def U(p):
    """Formal row names, retaining even the name (2, E) of the zero row."""
    if p % 2 == 0 or p % 3:
        return set()
    if p % 4 == 3:
        return {((p + 1) // 2, 'E')}
    if p % 9 == 0:
        return {((p // 3 + 1) // 2, 'E')}
    x = 2 * (p // 3)
    return {(x, 'B')} if x % 6 == 2 else set()


def V(n):
    row = U(n)
    for j in range(1, (n - 1).bit_length()):
        m = 1 + (-n) % (1 << j)
        if member(j, m):
            row ^= U((n + m - 1) >> j)
    return row


def names(y, kind):
    if kind == 'E':
        row = set()
        q = 2 * y - 1
        while q % 3 == 0:
            row ^= V(q)
            q = 2 * q // 3
    else:
        row = {(y, 'B')}
        d = (y + 2) // 4
        if branch(d) is None:
            q = (d + 2) // 4
            while q % 3 == 0:
                row ^= V(q)
                q = 2 * q // 3
    return row


def compressed(y, kind):
    if kind == 'B':
        assert y % 24 == 14
        return {y}
    return L(y) ^ {psi(y)}


def check(y, kind):
    r = names(y, kind)
    assert (y, kind) in r
    factor = 1536 if kind == 'B' else (24 if y % 24 == 14 else 96)
    assert all(factor * (z - 2) <= y - 2 and z < y
               for z, t in r - {(y, kind)})
    actual = set()
    for z, t in r:
        actual ^= compressed(z, t)
    other = gamma(y) if kind == 'B' else psi(y)
    assert actual == M(y) ^ M(other)


def main(limit):
    size = 0
    for y in range(2, limit + 1, 6):
        x, twin = preimages(y)
        assert M(x) == M(twin)
        assert y in M(y)
        assert all(z < y and rho(z) < rho(y) for z in M(y) - {y})
        assert project(rho(y)) == y
        check(y, 'E')
        size += 1
        if y % 24 == 14:
            assert rho(gamma(y)) <= (y + 2) // 4
            check(y, 'B')
            size += 1
    print(f"Checked all {size} defect rows through y = {limit}.")


if __name__ == "__main__":
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 100_000)
