"""Exact checks for DEADLINE.md. Uses only Python's standard library."""
from functools import lru_cache
from itertools import combinations


def observe(x, t):
    y, m = x, 1
    raw = coeff = None
    for j in range(1, t + 1):
        if y % 2:
            m *= 3
            y = 3*y + 1
        y //= 2
        if y < x and raw is None:
            raw = j
        if m < 1 << j and coeff is None:
            coeff = j
    return raw, coeff, y, m


def small_lifts(u, t):
    return [u + (j << t) for j in (1, 4, 6)]


def columns(s):
    r = (3**s).bit_length() - 1
    # a[j] is the time of the (j+1)-st odd departure.
    # It suffices to check multiplier positivity just before each odd,
    # and at the end. The first bit must be one.
    for a in combinations(range(r), s):
        if a[0] or any((1 << i) >= 3**j for j, i in enumerate(a) if j):
            continue
        yield sum((1 << i)*3**(s-j-1) for j, i in enumerate(a))


def verify_cover():
    bad = [0, 1]
    for s in range(2, 14):
        m = 3**s
        cs = list(columns(s))
        assert len(set(cs)) == len(cs)
        def fails(e):
            b = pow(2, -e, m)
            a = sorted(set(b*c % m for c in cs))
            return 2*max(y-x for x, y in zip(a, a[1:] + [a[0]+m])) > m
        bad = [e for b in bad for e in range(b, 2*m//3, 2*m//9) if fails(e)]
        print("odds", s, "columns", len(cs), "uncovered", len(bad))
    assert not bad


@lru_cache(None)
def schedule(t):
    # minimum multiplicative gap below 1 at any date through t
    a, q = 1, 0
    gap = 1 << t
    for i in range(1, t + 1):
        while 3*a < 1 << i:
            a *= 3
            q += 1
        gap = min(gap, ((1 << i)-a) << (t-i))
    s = 13
    while True:
        m = 3**s
        r = m.bit_length()-1
        # 1 < 3^s/2^r <= 1+gap/(4*2^t)
        if ((m-(1 << r)) << (t+2)) <= gap << r and \
                (4*(r+t) << t) < gap << (r+t-1):
            return r, s, m
        s += 1


PREFIX = tuple(columns(13))


def lift(u, t):
    r, s, m = schedule(t)
    n = r+t
    assert r >= 20 + s-13
    a = 3**(s-13)
    # suffix of prefix is s-13 odds, then r-20-(s-13) evens
    tail = (a - (1 << (s-13))) << 20
    inv = pow(2, -n, m)
    for c in PREFIX:
        C = a*c + tail
        j0 = (inv*(C-(u << r))) % m
        # smallest j having that residue and yielding n or more bits
        offset = (u << r) + (j0 << n) - C
        assert offset % m == 0
        x = offset // m
        x += (((1 << (n-1)) - x + (1 << n)-1) >> n) << n
        if x < 1 << n:
            assert x.bit_length() == n
            return x
    raise AssertionError((u, t))


def run():
    verify_cover()
    for t in (8, 16, 31, 64, 100, 256, 1000):
        print("horizon", t, "prefix (steps, odds)", schedule(t)[:2])
    total = big = 0
    for t in range(1, 16):
        for u in range(1 << t):
            _, c, _, _ = observe(u, t)
            ds = [observe(z, z.bit_length())[0] for z in small_lifts(u, t)]
            assert all(d is not None for d in ds) == (c is not None)
            if c:
                assert ds == [c]*3
            total += 1
            if 8 <= t <= 11:
                x = lift(u, t)
                r, s, m = schedule(t)
                early, _, v, p = observe(x, r)
                assert early is None and p == m and v % (1 << t) == u
                d = observe(x, x.bit_length())[0]
                assert d == (r+c if c is not None else None)
                big += 1
    print("all residues for three lifts", total, "for single lift", big)


if __name__ == "__main__":
    run()
