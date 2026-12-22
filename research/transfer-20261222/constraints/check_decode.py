"""Exact finite checks of DECODE.md. No asymptotic claims are tested."""

from itertools import product


def run(x, steps):
    count = 0
    for _ in range(steps):
        if x & 1:
            x = 3 * x + 1
            count += 1
        x //= 2
    return count, x


def constant(word):
    c = 0
    for i, b in enumerate(word):
        if b:
            c = 3 * c + (1 << i)
    return c


def gap(points, period):
    ordered = sorted(set(points))
    return max(y - x for x, y in zip(ordered, ordered[1:] + [ordered[0] + period]))


PREFIXES = [w for w in product((0, 1), repeat=6) if sum(w) == 3]


def cover(p, width, r):
    assert 3 <= r <= p - 3
    period = 1 << width
    starts = []
    for w in PREFIXES:
        word = w + (1,) * (r - 3) + (0,) * (p - r - 3)
        a = (-constant(word) * pow(3**r, -1, 1 << p)) % (1 << p)
        q, c = run(a, p)
        assert q == r
        assert (c << p) == 3**r * a + constant(word)
        starts.append((a, c * pow(3**r, -1, period) % period))
    assert 4 * gap([s for _, s in starts], period) < period
    return starts


def verify_cover():
    cs = [constant(w) for w in PREFIXES]
    assert len(cs) == 20
    worst = max(
        gap([(j * c) % 27 for c in cs], 27)
        for j in range(27) if j % 3
    )
    assert worst == 6
    checks = 0
    for n in [64, 101, 258, 513]:
        m = n // 4
        l = n.bit_length() + 3
        p = n - m - l
        for r in (m, m + 2, 2 * m - 1):
            cover(p, m + l + 1, r)
            checks += 1
    return worst, checks


def decoder(l, r, m):
    period = 2 << l
    assert m < (1 << (l - 2))
    f = [run(z, l)[1] & 1 for z in range(period)]
    patterns = {}
    for q in range(m + 1):
        slope = pow(3, r + q, period)
        for z in range(period):
            t = bytes(f[(z + slope * v) % period] for v in range(period))
            assert t not in patterns
            patterns[t] = (q, z)
    return patterns


def verify_access():
    p, l, m, r = 18, 5, 3, 7
    width = m + l + 1
    n = p + width - 1
    period = 1 << width
    starts = cover(p, width, r)
    patterns = decoder(l, r, m)
    h = []
    ordinary = 0
    for y in range(period):
        answers = []
        for a, s in starts:
            u = (y - s) % period
            if period // 4 <= u < period // 2:
                x = a + (u << p)
                assert x.bit_length() == n
                answers.append(run(x, n)[1] & 1)
                ordinary += 1
        expected = run(3**r * y, m + l)[1] & 1
        assert set(answers) == {expected}
        h.append(expected)

    for y in range(period):
        table = bytes(h[(y + (v << m)) % period] for v in range(2 << l))
        q, z = run(3**r * y, m)
        assert patterns[table] == (q, z % (2 << l))
    return ordinary, period


def verify_coefficient(m, length, r):
    """Compare signed histograms at a primitive root of order 2**J."""
    period = 2 << (m + length)
    half = period // 2
    q = m // 2
    slope = 3 ** (r + q)
    lhs, rhs = [0] * half, [0] * half

    def add(histogram, index, weight):
        t = index % period
        histogram[t % half] += weight if t < half else -weight

    for y in range(period):
        count, z = run(3**r * y, m)
        if count == q and z % (1 << length) == 0:
            sign = 1 - 2 * ((z >> length) & 1)
            add(lhs, -slope * y, sign)
    for w in product((0, 1), repeat=m):
        if sum(w) == q:
            add(rhs, constant(w), 2)
    assert lhs == rhs


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    print("Maximum gap numerator over 27 and launch sizes checked", verify_cover())
    print("Ordinary evaluations and recovered tables", verify_access())
    print("Distinct legal tables", sum(
        len(decoder(l, 5, (1 << (l - 2)) - 1)) for l in range(3, 8)
    ))
    checks = 0
    for m in range(1, 10):
        for length in (0, 1, 2, 4):
            for r in (0, m, m + 1):
                verify_coefficient(m, length, r)
                checks += 1
    print("Exact coefficient identities", checks)


if __name__ == "__main__":
    main()

