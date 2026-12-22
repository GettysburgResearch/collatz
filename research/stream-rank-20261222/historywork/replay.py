"""Finite checks for COMPILER.md and a small end-to-end example.

Run python3 -B replay.py without -O. No random input or external packages.
"""
from functools import lru_cache
from itertools import combinations


def run(z, k):
    q = 0
    for _ in range(k):
        e = z & 1
        q += e
        z = ((3 * z + 1) if e else z) >> 1
    return z, q


# A row is (length, odd count, input anchor, output anchor).
B, M = 2**14, 3**9


def wire_tables():
    constants = [
        sum((1 << t) * 3**(8-i) for i, t in enumerate(ts))
        for ts in combinations(range(14), 9)
    ]
    mult = -pow(M, -1, B)
    coords = {c: (mult*c) % B for c in constants}
    spans = max(constants) - min(constants)
    assert spans == 594301 < 200*(M-B) and M**4 > 2*B**4
    alphabet = {}
    for c0, x in coords.items():
        y = (M*x+c0)//B
        assert run(x, 14) == (y, 9)
        alphabet[x] = y
    assert len(alphabet) == len(constants) == 2002
    backwards = {}
    for c0 in constants:
        for c1 in constants:
            d = c1-c0
            backwards.setdefault(d % M, (d, coords[c0]))
    assert len(backwards) == M
    live = {-1: []}
    sizes = []
    for _ in range(6):
        nxt = {}
        for e, path in live.items():
            for x, y in alphabet.items():
                h, w = divmod(x+e, B)
                if w in alphabet:
                    d = alphabet[w]+M*h-y
                    nxt.setdefault(d, path+[(14, 9, x, y)])
        live = nxt
        sizes.append(len(live))
    assert sizes == [24, 105, 185, 277, 388, 514]
    assert all(d in live for d in range(-200, 201))
    print("Wire cover and span", len(backwards), spans, "reachable sizes", sizes)
    return live, backwards, alphabet


def wire(target, data):
    live, backwards, alphabet = data
    d = target
    tail = []
    while abs(d) > 200:
        delta, x = backwards[(B*d) % M]
        y = alphabet[x]
        e = (B*d-delta)//M
        assert abs(e) < abs(d) and B*d == M*e+delta
        assert run(x+e, 14) == (y+d, 9)
        tail.append((14, 9, x, y))
        d = e
    result = live[d]+tail[::-1]
    e = -1
    for k, q, x, y in result:
        z, r = run(x+e, k)
        assert r == q
        e = z-y
    assert e == target
    return result


@lru_cache(maxsize=None)
def row_value(x, k):
    return run(x, k)


def adjacent_rows(d, s, limit):
    for k in range(1, limit+1):
        for x in range(1 << k):
            y, q = row_value(x, k)
            z, u = row_value(x+d, k)
            if u != q:
                continue
            v, r = row_value(x+d+s, k)
            if r == q and abs(v-z) == 1:
                yield (z-y, v-z), (k, q, x, y)


def adjacent_tables():
    small = {(d, s) for d in range(-100, 101) for s in (-1, 1) if d+s != 0}
    assert len(small) == 400
    solved = {(0, 1): []}
    sizes = [1]
    while solved.keys() != small:
        additions = {}
        for d, s in sorted(small - solved.keys()):
            for pair, row in adjacent_rows(d, s, 11):
                if pair in solved:
                    additions[d, s] = [row]+solved[pair]
                    break
        assert additions
        solved.update(additions)
        sizes.append(len(solved))
    shrink = {}
    for d in range(512):
        for s in (-1, 1):
            for (f, _), row in adjacent_rows(d, s, 9):
                k, q, x, y = row
                a, b = 3**q, 1 << k
                if 27*b <= 512*a and 64*a <= 27*b and abs(f*b-a*d) <= 4*b:
                    shrink[d, s] = row
                    break
    assert len(shrink) == 1024
    print("Adjacent triple cover", len(shrink), "small sizes", sizes)
    return solved, shrink


def triple(d, s, data):
    solved, shrink = data
    rows = []
    while abs(d) > 100:
        row = shrink[d % 512, s]
        k, q, x, y = row
        z, p = run(x+d, k)
        v, r = run(x+d+s, k)
        assert p == q == r and abs(v-z) == 1 and abs(y-z) < abs(d)
        d, s = z-y, v-z
        assert d+s != 0
        rows.append(row)
    for row in solved[d, s]:
        k, q, x, y = row
        z, p = run(x+d, k)
        v, r = run(x+d+s, k)
        assert p == q == r and abs(v-z) == 1
        d, s = z-y, v-z
        rows.append(row)
    assert (d, s) == (0, 1)
    return rows


def normalize(k, word, records):
    """Records are (endpoint, count) ordered by label. Equalize, then reach -1."""
    vals = list(records)
    assert len(vals) == 2 and vals[0] != vals[1]

    def one(i, e):
        nonlocal k, word
        bit = e ^ (vals[i][0] & 1)
        word += bit << k
        k += 1
        for h, (z, q) in enumerate(vals):
            y, u = run(z+bit*3**q, 1)
            vals[h] = y, q+u
        assert vals[0] != vals[1]

    def to_tie(i):
        j = 1-i
        while vals[j][1] != vals[i][1]:
            g = vals[j][1]-vals[i][1]
            assert g > 0
            d = vals[j][0]-3**g*vals[i][0]
            if (g, d) == (1, 1):
                for e in (0, 1, 1, 0, 1):
                    one(i, e)
                assert vals[j] == (vals[i][0]-1, vals[i][1])
            else:
                one(i, int(d == 0 or d % 2 == 1))

    to_tie(int(vals[0][1] > vals[1][1]))
    while vals[1][0]-vals[0][0] != -1:
        i = int(vals[1][0] < vals[0][0])
        old = vals[1][0]-vals[0][0]
        one(i, 0)
        to_tie(i)
        new = vals[1][0]-vals[0][0]
        assert new == -1 or abs(new) < abs(old) or (old < -1 and new == 1)
    return k, vals[0][1], word, vals[0][0]


def leaf(s, k, word):
    arms = [run(z+word, k) for z in range(1 << s)]
    records = sorted(set(arms), key=lambda v: v[1])
    assert len(records) == 2 and records[0][1] < records[1][1]
    labels = [records.index(v) for v in arms]
    k, q, w, y = normalize(k, word, records)
    rows = []
    for z, a in enumerate(labels):
        assert run(w+z, k) == (y-a, q)
        rows.append([(k, q, w+z, y)])
    return rows, labels


def clock(rows):
    return sum(v[0] for v in rows), sum(v[1] for v in rows)


def pad(rows, u):
    k, q = clock(rows)
    l, p = 24*u-k, 11*u-q
    f, g = l-2*p, 5*p-2*l
    assert min(f, g) >= 0
    ans = rows+[(5, 2, 4, 2)]*f+[(2, 1, 2, 2)]*g
    assert clock(ans) == (24*u, 11*u)
    return ans


def nand_parts(k, q, wires, triples):
    n = 16+(5*pow(3**q, -1, 16)) % 16
    j = (n*3**q-5)//16
    assert n*3**q == 5+16*j and j >= 1
    d = 3+9*j
    for a in (0, 1):
        for b_ in (0, 1):
            assert run(13+a*n*3**q-b_, 4) == (8+a*(d-b_), 2)
    head = wire(n << k, wires)
    tail = [(4, 2, 13, 8)]+triple(d, -1, triples)
    h, r, x, y = tail[-1]
    tail[-1] = h, r, x, y+1
    return head, tail


def launch(rows, terminal, extra):
    # The backward anchor substitution uses only fixed counts and anchors.
    numerator, denominator = terminal, 1
    bits = extra
    for k, q, x, y in reversed(rows):
        translated = (numerator - y * denominator) << k
        denominator *= 3**q
        numerator = x * denominator + translated
        bits += k
    modulus = 1 << bits
    return numerator * pow(denominator, -1, modulus) % modulus


def wrappers(rows, ans):
    k, q = clock(rows)
    a = launch(rows, 0, 1)
    z, u = run(a, k)
    assert z % 2 == ans and u == q
    U = 1 << k
    x = 9*U//2+(a-9*U//2) % (2*U)
    if x % 3 == 0:
        x += 2*U
    v, c = divmod(x, 9)
    r = {1: 4, 2: 8, 4: 24, 5: 34, 7: 49, 8: 48}[c]
    X = 64*v+r
    assert X.bit_length() == k+6 and run(X, 6) == (x, 2)
    assert run(X, X.bit_length())[0] % 2 == ans

    m, s = k+2, q+1
    p = 8*m
    M0 = 1 << (m+p)
    a = launch(rows, 1, p)
    y = 2*(2*a-1)*pow(3, -1, M0) % M0
    lo, r = -1, 2 * (m + p)
    while r - lo > 1:
        mid = (lo + r) // 2
        if 2 * 3**(s + mid) >= M0 << mid:
            r = mid
        else:
            lo = mid
    assert 2 * 3**(s + r) >= M0 << r
    assert r == 0 or 2 * 3**(s + r - 1) < M0 << (r - 1)
    v = M0 + (pow(3, -r, M0)*(y+1)) % M0
    X = (v << r)-1
    N = X.bit_length()
    assert N == r+m+p+1
    z = X
    first = None
    for i in range(1, N+1):
        z, _ = run(z, 1)
        if first is None and z < X:
            first = i
        if i == N-1 and ans:
            assert 2*z > X and 5*z < 4*X
    assert first == (N-1 if ans else None)
    if not ans:
        assert z**8 > (X**8 << N)


def main():
    assert __debug__
    wires = wire_tables()
    triples = adjacent_tables()
    for g in range(10):
        for d in range(-200, 201):
            if g or d:
                normalize(0, 0, [(0, 0), (d, g)])
                normalize(0, 0, [(d, g), (0, 0)])
    for k, q, x, y in ((5, 2, 4, 2), (2, 1, 2, 2)):
        for a in (0, 1):
            assert run(x-a, k) == (y-a, q)
    for c, r in zip((1, 2, 4, 5, 7, 8), (4, 8, 24, 34, 49, 48)):
        assert run(r, 6) == (c, 2)
    left, a = leaf(3, 11, 1168)
    right, b_ = leaf(2, 5, 20)
    k, q = clock(right[0])
    head, tail = nand_parts(k, q, wires, triples)
    maps = []
    for x, L in enumerate(left):
        for y, R in enumerate(right):
            rows = L+head+R+tail
            wrappers(rows, 1-a[x]*b_[y])
            maps.append(launch(rows, 0, 1))
    k0, q0 = clock(rows)
    modulus = 1 << (k0+1)
    assert all((v-maps[0]-sum(maps[1 << j]-maps[0] for j in range(5)
                               if i >> j & 1)) % modulus == 0
               for i, v in enumerate(maps))
    print("Two independent probes", a, b_, "NAND cases", len(maps),
          "clock and count", k0, q0)
    # Check a padded NAND and both possible Boolean outcomes.
    L = pad(left[0], clock(left[0])[0])
    R = pad(right[-1], clock(right[-1])[0])
    head, tail = nand_parts(*clock(R), wires, triples)
    for x in (a.index(0), a.index(1)):
        y = b_.index(1)
        L = pad(left[x], clock(left[x])[0])
        R = pad(right[y], clock(right[y])[0])
        rows = L+head+R+tail
        k, q = clock(rows)
        z = launch(rows, 1, 3)
        v, u = run(z, k)
        assert u == q and v % 8 == a[x]*b_[y]
    print("Padded NAND and both exact deadline wrappers passed")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O so that all checks are active.")
    main()
