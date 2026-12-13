"""Finite checks of the affine-line identity, tilting and swap classes."""
from fractions import Fraction as F
from itertools import product


def parity(x, length):
    word = 0
    for i in range(length):
        bit = x % 2
        word |= bit << i
        x = (3 ** bit * x + bit) // 2
    return word, x


def numerator(word, length):
    d = 0
    for i in range(length):
        bit = (word >> i) & 1
        d = d * 3 ** bit + bit * (1 << i)
    return d


def order(n, p):
    assert n != 0
    v = 0
    while n % p == 0:
        n //= p
        v += 1
    return v


def line_test(length, a, c, x0, z0):
    assert a % 2 and c % 2
    total = F()
    for y in range(1 << length):
        e, xe = parity(a * y + x0, length)
        f, zf = parity(c * y + z0, length)
        p, q = e.bit_count(), f.bit_count()
        top = max(p, q)
        residual = (a * 3 ** (top - q) * zf - c * 3 ** (top - p) * xe)
        assert residual << length == (
            3 ** top * (a * z0 - c * x0)
            + a * 3 ** (top - q) * numerator(f, length)
            - c * 3 ** (top - p) * numerator(e, length)
        )
        # Rational tilt 5/8. Opposite steps contribute exactly 1/2.
        d = (e ^ f).bit_count()
        t = (e & f).bit_count()
        total += F(1, 2) ** d * F(5, 8) ** t * F(3, 8) ** (length - d - t)
    assert total == 1


def swaps(length, a, c):
    # One representative per orientation class, then every orientation.
    kinds = [0, 0]
    for e, f in product(range(1 << length), repeat=2):
        p, q = e.bit_count(), f.bit_count()
        top = max(p, q)
        first, second = [], []
        for i in range(0, length - 1, 2):
            if ((e >> i) & 3) not in (1, 2) or ((e ^ f) >> i) & 3:
                continue
            left = a * 3 ** (top - (f % (4 << i)).bit_count())
            right = c * 3 ** (top - (e % (4 << i)).bit_count())
            group = first if order(left, 3) != order(right, 3) else second
            group.append((i, (left - right) << i))
        group = first if len(first) >= len(second) else second
        if not group or any((e >> i) & 1 for i, _ in group):
            continue
        kinds[int(group is second)] += 1
        prime = 3 if group is first else 2
        assert len({order(delta, prime) for _, delta in group}) == len(group)
        vals = set()
        for mask in range(1 << len(group)):
            flip = sum(3 << i for j, (i, _) in enumerate(group) if mask >> j & 1)
            diff = (a * 3 ** (top - q) * numerator(f ^ flip, length)
                    - c * 3 ** (top - p) * numerator(e ^ flip, length))
            if mask == 0:
                reference = diff
            else:
                predicted = sum(delta for j, (_, delta) in enumerate(group)
                                if mask >> j & 1)
                assert diff == reference - predicted
            assert diff not in vals
            vals.add(diff)
    assert min(kinds) > 0
    return kinds


if __name__ == '__main__':
    for k in range(1, 10):
        for a, c in [(1, 5), (7, 9), (15, 1), (27, 19)]:
            for x, z in [(0, 3), (17, 42), (1, 3 ** 100)]:
                line_test(k, a, c, x, z)
    print('Checked 108 affine lines through length nine.')
    for a, c in [(1, 5), (7, 9), (15, 1)]:
        print('Swaps for slopes', a, c, 'and eight-bit pairs', swaps(8, a, c))
