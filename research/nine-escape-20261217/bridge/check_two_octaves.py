"""Exact finite checks for TWO_OCTAVES.md. Run with python3 -B."""
from fractions import Fraction
from functools import lru_cache


def image(s, k):
    return ((k << s) + 1) // 3


@lru_cache(maxsize=None)
def preimages(s, k):
    return tuple(x >> s for x in range(3 * k - 1, 3 * k + 2)
                 if x % (1 << s) == 0)


def advance(pairs, s, bound):
    # Sorted gaps suffice, since interchanging their histories preserves
    # feasibility and the reverse maps are nondecreasing.
    return {(p, q) for x, y in pairs for p in preimages(s, x)
            for q in preimages(s, y)
            if p <= q and p + q <= bound and image(s, p + q) == x + y}


def pairs_under(bound):
    return ((p, q) for p in range(1, bound // 2 + 1)
            for q in range(p, bound + 1 - p))


def forward_audit():
    for m in range(2, 20):
        pairs = list(pairs_under(m))
        for s in (1, 2):
            for i in range(0, len(pairs), 5):
                start = set(pairs[i:i + 5])
                brute = {(p, q) for p, q in pairs
                         if (image(s, p), image(s, q)) in start
                         and image(s, p + q) == image(s, p) + image(s, q)}
                assert advance(start, s, m) == brute


def power(i):
    z = 3 ** i
    return Fraction(z, 1 << (z.bit_length() - 1))


def clock(start, n):
    assert 1 <= start < 2
    for _ in range(n):
        start *= 3
        s = 2 if start >= 4 else 1
        start /= (1 << s)
        assert 1 <= start < 2
        yield s


def finite_certificate():
    m, n = 2048, 110
    pairs = pairs_under(m)
    for i, s in enumerate(clock(Fraction(1), n), 1):
        pairs = advance(pairs, s, m)
        if i < n:
            assert pairs
    assert not pairs

    # Width in multiplicative coordinates of the cylinder at phase zero.
    width = 2 / max(power(i) for i in range(1, n + 1))
    net = sorted(power(i) for i in range(147)) + [Fraction(2)]
    assert max(y / x for x, y in zip(net, net[1:])) <= width
    assert n + 146 == 256 and 2 * 938 * 3 + 2 * 256 < 3 * m
    return m, n, len(net) - 1


def graph_audit(m, n):
    # Start phases just at the cuts, right-continuous convention.
    grid = sorted([Fraction(1)] + [2 / power(i) for i in range(1, n + 1)])
    grid.append(Fraction(2))
    sections = []
    for t in grid[:-1]:
        data = list(range(1, m + 1))
        for s in reversed(list(clock(t, n))):
            data = [min(m, image(s, x)) for x in data]
        sections.append(sorted(set(data)))
    assert len({len(a) for a in sections}) == 1
    from bisect import bisect_right
    for i, t in enumerate(grid[:-1]):
        s = next(clock(t, 1))
        v = bisect_right(grid, 3 * t / (1 << s)) - 1
        assert sections[i] == [min(m, image(s, k)) for k in sections[v]]
    valid = []
    for f in zip(*sections):
        unclipped = True
        for i, t in enumerate(grid[:-1]):
            s = next(clock(t, 1))
            v = bisect_right(grid, 3 * t / (1 << s)) - 1
            if f[i] != image(s, f[v]):
                unclipped = False
                break
        if unclipped:
            assert f[0] % 2 and f[-1] == 2 * f[0] - 1
            assert list(f) == sorted(f)
            valid.append(f[0])
    assert 1 in valid
    return valid


def normalize_audit():
    checked = 0
    for start in range(3, 3000, 2):
        x = start
        w = Fraction(start)
        # Choose the octave around the linear part directly.
        base = Fraction(3 * start, 4)
        theta = Fraction(start, base)
        for s in clock(theta, 30):
            shift = 2 if w < 2 * base else 1
            assert 2 * base <= shift * w < 4 * base
            z = shift * x
            v = 3 * x + 1
            a = (v & -v).bit_length() - 1
            w = 3 * w / (1 << a)
            x = v >> a
            if not base <= w < 4 * base:
                break
            z1 = x * (2 if w < 2 * base else 1)
            assert (z1 << s) == 3 * z + shift
            checked += 1
    assert checked > 1000
    return checked


def main():
    assert __debug__
    forward_audit()
    print("Lift steps", normalize_audit())
    print("Unclipped section minima", graph_audit(12, 96))
    print("Bound, forbidden length, rotation net size", finite_certificate())


if __name__ == "__main__":
    main()
