"""One ordinary first-descent launch for a batch of exact trajectory tests.

Rows for compile_pairs are (positive input, horizon, odd count, state).
Construction uses only the proposed rows, never their actual trajectories.
The literal Python implementation is for reproduction. See PACK.md for space.
"""
from itertools import product
from math import comb


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def state(x, t):
    q = 0
    for _ in range(t):
        q += x & 1
        x = step(x)
    return q, x


def descent(x):
    z = x
    for _ in range(x.bit_length()):
        z = step(z)
        if z < x:
            return True
    return False


def confirm(x, expected):
    if x == 1:
        assert not expected
        return
    n = x.bit_length()
    z = x
    for _ in range(n-2):
        z = step(z)
        assert z >= x
    z = step(z)
    if expected:
        assert x < 2*z and 100*z < 96*x
    else:
        assert z > x and step(z) > (x << (n//8))


def represent(q, c):
    """Independent greedy reference. Never called by the encoder."""
    if q < 0 or q > c.bit_length():
        return False
    for i in reversed(range(q)):
        if c <= 0:
            return False
        c = (c//(c & -c) - 3**i)//2
    return c == 0


def gap(h, q):
    return h+(q+1)*(2*q+1)


def pack(rows):
    if not rows:
        return 1, 1
    if any(c <= 0 or not c % 3 or not 1 <= q <= c.bit_length() for q, c in rows):
        return 1, 3
    total = sum(q for q, c in rows)
    h = max(c.bit_length() for q, c in rows)
    width = gap(h, total)
    out = 0
    for i, (q, c) in enumerate(rows):
        out = out*3**q + (c << (i*width))
    return total, out


def bounded(q, c, t):
    if q == 0:
        return [] if c == 0 else [(1, 3)]
    if not (1 <= q <= t and c > 0 and c % 3 and q <= c.bit_length()):
        return [(1, 3)]
    return [(q, c)] + [(q+1, 3*c+(1 << i)) for i in range(t, c.bit_length())]


def launch(q, c):
    if q < 1 or c < 1 or c % 3 == 0 or q > c.bit_length():
        return launch(1, 5)
    m = 4*(gap(c.bit_length(), q)+2*q+5)
    for r in (2*m, 2*m+1):
        v = 3**(r+q)
        b = v.bit_length()
        if 20*v <= 19*(1 << b):
            break
    assert 2*v > 1 << b and 20*v <= 19*(1 << b)
    l = b-r
    assert l > m
    mod = 1 << l
    u = ((3**q-c)*pow(v, -1, mod)) % mod or mod
    x = ((u+mod) << r)-1
    assert x.bit_length() == b+1
    return x


def compile_pairs(rows):
    tests = []
    for x, t, q, y in rows:
        if x <= 0 or y <= 0 or t < 0 or not 0 <= q <= t:
            return launch(1, 5)
        tests.extend(bounded(q, (y << t)-3**q*x, t))
    return launch(*pack(tests))


def check():
    from itertools import combinations

    def word(w):
        return sum(2**a*3**(len(w)-1-i) for i, a in enumerate(w))

    # All short words with all proposed cut positions, and the greedy reference.
    count = 0
    for q in range(9):
        for w in combinations(range(8), q):
            c = word(w)
            assert represent(q, c)
            for t in range(9):
                expected = not w or w[-1] < t
                rs = bounded(q, c, t)
                assert all(represent(*a) for a in rs) == expected
                assert represent(*pack(rs)) == expected
                count += 1
    print("word / deadline cases", count)
    assert count == 9*sum(comb(8, q) for q in range(9))

    small = [(q, c) for q in range(1, 4) for c in range(1, 26)]
    for pair in product(small, repeat=2):
        assert represent(*pack(pair)) == all(represent(*a) for a in pair)
    print("ordered pairs of sums", len(small)**2)
    count = 0
    for q in range(1, 7):
        for c in range(1, 301):
            confirm(launch(q, c), represent(q, c))
            count += 1
    print("direct sum launches", count)

    cases = [(2, 1, 1, 4)]  # passes the unbounded sum, fails the time condition
    for x in range(1, 24):
        for t in range(6):
            q, y = state(x, t)
            cases.extend([(x, t, q, y), (x, t, q, y+1)])
            if q < t:
                cases.append((x, t, q+1, 3*y+1))
    def verify(batch):
        u = compile_pairs(batch)
        confirm(u, all(state(x, t) == (q, y) for x, t, q, y in batch))
        return u.bit_length()
    sizes = [verify([a]) for a in cases]
    print("complete pair launches", len(sizes), "max bits", max(sizes))
    good = [(x, t, *state(x, t)) for x, t in [(3, 3), (8, 3), (9, 4), (13, 3)]]
    sizes = [verify([])]
    for bits in product((0, 1), repeat=4):
        batch = [row if bit else cases[0] for row, bit in zip(good, bits)]
        sizes.append(verify(batch))
    print("batch launches", len(sizes), "max bits", max(sizes))


if __name__ == "__main__":
    check()
