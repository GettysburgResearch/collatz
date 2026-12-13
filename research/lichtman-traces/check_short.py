"""Finite controls for the short degrees. Python 3.10 or newer."""
from collections import Counter
from math import gcd, lcm, prod

from check import trace


def divisions(n):
    return [k for k in range(1, n+1) if n % k == 0]


def phi(n):
    return sum(gcd(j, n) == 1 for j in range(1, n+1))


def reference(x, k):
    m = (1 << k)-1
    return {1+(x*(1 << i)-1) % m for i in range(k)}


def test_rotations(count):
    for k in range(1, 20, 2):
        for x in range(1, 1025):
            assert trace(x, k) == reference(x, k)
            count['odd rotations'] += 1
    # At even degrees there is a genuine issue if a rotation repeats.
    assert not trace(5, 4) and not trace(15, 4)
    assert reference(5, 4).isdisjoint(reference(15, 4))


def test_overlap(count):
    for b in [2, 4, 8, 9, 16, 101, 1024]:
        c = {}
        for m in range(1, 61):
            q, r = divmod(b**m-1, prod(c[z] for z in divisions(m) if z < m))
            assert not r
            c[m] = q
        for step in range(1, 12):
            for row in range(1, step+1):
                js = 1
                for m in range(row, 61, step):
                    assert m % gcd(js, c[m]) == 0
                    js = lcm(js, c[m])
                    count['lcm steps'] += 1


def test_small_degrees(count):
    # First maximum degree for which all odd parts through L bits separate.
    for length in range(2, 17):
        names = [0]*(1 << (length-1))
        for k in range(1, 2*length+2, 2):
            node = {}
            for j, old in enumerate(names):
                label = old, min(reference(2*j+1, k))
                names[j] = node.setdefault(label, len(node))
            if len(node) == len(names):
                break
        else:
            raise AssertionError(length)
        print('L, first separating odd cutoff', length, k)
        count['boxes'] += 1
    for k in range(1, 81):
        y = 1 + 2*prod((1 << j)-1 for j in range(1, k+1))
        assert y % 2 == 1 and y > 1
        assert y < 1 << (k*k+3)
        for j in range(1, k+1):
            assert trace(1, j) == trace(y, j)
            count['lower examples by degree'] += 1


def test_bins(count):
    # Integer versions of the dimension and height margins.
    for m in range(12, 201):
        d = (pow(3*m, 400)-1).bit_length() | 1
        b = 1 << d
        h = (3*m)**144
        assert d <= 402*(3*m).bit_length()
        D = sum(map(phi, range(1, m+1, 2)))
        for w in {100, 101, D, m*m}:
            if w < 100:
                continue
            n = 95*w//100
            assert n <= m*m and 2*n*h*h < b
            assert (6*n*m*m*h+1)**144 <= (h+1)**149
            assert (149*w-144*n)*10 < 144*w
            assert ((4*h)**100).bit_length() <= d*(98*w-100*n)
            assert (2*m**w).bit_length() <= d*w//100
            assert 2*w < b
            count['height margins'] += 1


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('run without -O')
    checks = Counter()
    test_rotations(checks)
    test_overlap(checks)
    test_small_degrees(checks)
    test_bins(checks)
    print(dict(checks))
