"""Finite exact checks for PASCAL.md. Use Python 3 with assertions."""

from itertools import accumulate
from math import comb


def completion(start):
    """Rows use only nonnegative suffix sums and one binary choice."""
    a = start
    right = ()
    while True:
        suffixes = list(accumulate(reversed(right), initial=0))
        height = suffixes[-1]
        bit = (a + height) % 2
        forcing = height + bit
        new_a = (3 * a + forcing) // 2
        yield a, forcing, len(right), bit, (5 * new_a > 8 * a)
        right = [s + bit for s in reversed(suffixes[bit:])]
        a = new_a


def weight(remaining, zeroes):
    if not zeroes:
        return int(remaining == 0)
    return comb(remaining + zeroes - 1, zeroes - 1)


def check(start, length, full):
    states, a, forcing, zeroes = [], [], [], []
    path = start
    crossed = None
    odd_min = None
    for n, (v, w, order, bit, crossing) in zip(range(length), completion(start)):
        assert bit == path % 2
        assert order == sum(1 - (z % 2) for z in states)
        assert v % 2 == w % 2
        if n:
            assert 2 * v == 3 * a[-1] + forcing[-1]
        a.append(v)
        forcing.append(w)
        states.append(path)
        zeroes.append(order + 1 - bit)
        if bit:
            odd_min = min(odd_min or path, path)
        if crossing and crossed is None:
            assert odd_min in (1, 3)
            crossed = n
        if full:
            weights = [weight(n - i, s) for i, s in enumerate(zeroes)]
            assert v == sum(t * z for t, z in zip(weights, states))
            assert w == sum(t * (z % 2) for t, z in zip(weights, states))
            da, de = a[::-1], forcing[::-1]
            for j in range(order + 1):
                assert da[0] > 0 and de[0] >= 0
                assert odd_min is None or odd_min * de[0] <= da[0]
                if j == order:
                    assert da[0] == path and de[0] == bit
                da = [x - y for x, y in zip(da, da[1:])]
                de = [x - y for x, y in zip(de, de[1:])]
        path = (path * 3**bit + bit) // 2
    return crossed


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions required")
    for x in range(1, 129):
        check(x, 40, True)
    observed = {x: check(x, 520, False) for x in (1, 3, 5, 7, 27, 31, 63, 871)}
    assert all(n is not None for n in observed.values())
    print("128 launches, full arrays through date 39")
    print("first crossings", observed)
