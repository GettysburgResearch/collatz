"""Exact finite tests for inverse cone counting. No escape is assumed."""
from math import comb


def odd_step(x):
    assert x > 0 and x % 2
    z = 3*x + 1
    return z // (z & -z)


def parents(y, cap):
    assert y > 0 and y % 2 and y % 3
    residues = [a for a in range(1, 7) if (2**a*y) % 9 in (4, 7)]
    assert len(residues) == 2
    for a in residues:
        x = (2**a*y - 1)//3
        while x <= cap:
            assert x % 2 and x % 3 and odd_step(x) == y
            yield x
            x = 64*x + 21


def cone(y, d, cap):
    if d == 0:
        return {y} if y <= cap else set()
    result = set()
    # Every next odd step from a positive x is at most 2x.
    for u in parents(y, cap << (d-1)):
        branch = cone(u, d-1, cap)
        assert result.isdisjoint(branch)
        result |= branch
    return result


def floor_log2_ratio(a, b):
    assert a > 0 and b > 0
    n = a.bit_length() - b.bit_length()
    return n - int((a << max(-n, 0)) < (b << max(n, 0)))


def test_bounds(y, d, n, size):
    m = floor_log2_ratio(3**d << n, y)//6
    low = (1 << d)*comb(m, d) if m >= d else 0
    k = floor_log2_ratio(1 << (n+d), y)//6
    high = (1 << d)*comb(k+d, d) if k >= 0 else 0
    assert low <= size <= high, (y, d, n, low, size, high)


def main():
    roots = (5, 7, 11, 13, 17, 19)
    direct = {(y, d): set() for y in roots for d in range(5)}
    for x in range(1, 2**18 + 1, 2):
        if x % 3 == 0:
            continue
        y = x
        for d in range(5):
            if (y, d) in direct:
                direct[y, d].add(x)
            y = odd_step(y)
    sizes = {}
    for y, d in direct:
        values = cone(y, d, 2**34)
        assert direct[y, d] == {x for x in values if x <= 2**18}
        for n in range(35):
            size = sum(x <= 1 << n for x in values)
            test_bounds(y, d, n, size)
            sizes[y, d, n] = size
    print("cone equality checks", len(direct), "dyadic bound checks", len(sizes))
    print("root 7 at 2^34, depths 0 through 4", [sizes[7, d, 34] for d in range(5)])


if __name__ == "__main__":
    main()
