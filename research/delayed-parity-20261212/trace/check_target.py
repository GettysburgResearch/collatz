"""Exact affine identities used for the fixed-target clock result."""

from fractions import Fraction as F


def check(test, *details):
    if not test:
        raise ArithmeticError(details)


def states(start, horizon):
    x, q, shift = start, 0, 0
    for t in range(horizon + 1):
        yield x, q, shift
        bit = x % 2
        shift = (3**bit) * shift + (bit << t)
        x = (3**bit * x + bit) // 2
        q += bit


def interval(z, a, q, t, length):
    slope = F(3**q, a << t)
    return (z - length) * slope, z * slope


def cover(source_count=768, horizon=48):
    targets = {1, 2, 4, 5, 7, 8, 10, 13, 17, 19, 28}
    paths = [list(states(x, horizon)) for x in range(source_count + 2)]
    even = odd = repeats = oriented = 0
    for x in range(1, source_count + 1):
        prev, fused = set(), False
        for t, (a, q, _) in enumerate(paths[x]):
            fused = fused or (a, q) == paths[x + 1][t][:2]
            if a not in targets:
                continue
            if a in prev:
                repeats += 1
            prev.add(a)
            if t == 0:
                continue
            if x % 2 == 0:
                v, z = 1, x // 2
                even += 1
            elif fused:
                v = ((x + 1) & -(x + 1)).bit_length() - 1
                z = (x + 1) >> v
                odd += 1
                check(v < t)
            else:
                continue
            check(1 <= z <= x, x, z)
            check(paths[z][t-v][:2] == (a, q), x, t, z)
            for size in (1, F(7, 6), 4):
                lo, hi = interval(x, a, q, t, size)
                low, high = interval(z, a, q, t-v, size)
                check(low <= lo < hi <= high, x, a, t, size)
                oriented += 1
    check(min(even, odd, repeats) > 0)
    print("source replacements, even, odd, repeat visits, inclusions",
          even, odd, repeats, oriented)


def first_visits():
    targets = {1, 2, 4, 5, 7, 8, 10, 13, 17, 19, 28}
    hits = cuts = covered = 0
    for x in range(1, 1025):
        prev = set()
        path = list(states(x, 44))
        product = F(1)
        for t, (a, q, shift) in enumerate(path):
            if a in prev:
                break
            prev.add(a)
            if a in targets:
                hits += 1
                value = F(x * 3**q, a << t)
                check(value == product, x, t)
                for i, (z, r, offset) in enumerate(path[:t+1]):
                    correction = F(offset, 1 << i)
                    weight = F(3**(q-r), a << (t-i))
                    check(value == (z - correction) * weight, x, t, i)
                    cuts += 1
                    if correction <= 2:
                        lo, hi = interval(z, a, q-r, t-i, 2)
                        check(lo <= value <= hi)
                        covered += 1
            if a % 2:
                product *= F(3*a, 3*a+1)
    check(0 < covered < cuts)
    print("first visits, prefix cuts, covered at length two", hits, cuts, covered)


if __name__ == "__main__":
    cover()
    first_visits()
