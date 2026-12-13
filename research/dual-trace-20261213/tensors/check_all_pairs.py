"""Exact controls for Sections 4 and 5 of ALL_PAIRS.md, Python 3.11.

Each integer matrix in the main test has a column of real Collatz
observations and a column carrying the exact homogeneous direction.
The remaining columns also satisfy the run equations. The test uses
gcds of maximal minors to compute cyclic indices independently of
their predicted powers of three.
"""

from fractions import Fraction
from itertools import combinations
from math import gcd, prod
from random import Random


def det(matrix):
    a = [list(row) for row in matrix]
    n = len(a)
    sign = 1
    divisor = 1
    for j in range(n):
        p = next((i for i in range(j, n) if a[i][j]), None)
        if p is None:
            return 0
        if p != j:
            a[j], a[p] = a[p], a[j]
            sign = -sign
        pivot = a[j][j]
        for i in range(j+1, n):
            for k in range(j+1, n):
                value = pivot*a[i][k] - a[i][j]*a[j][k]
                assert value % divisor == 0
                a[i][k] = value // divisor
        divisor = pivot
    return sign*divisor


def minors(rows, rank):
    if rank == 0:
        yield 1
        return
    if len(rows) < rank:
        return
    for cols in combinations(range(len(rows[0])), rank):
        for picked in combinations(rows, rank):
            yield abs(det([[r[i] for i in cols] for r in picked]))


def idx(rows, rank):
    return gcd(*minors(rows, rank))


def classify(rows, powers, lengths, K):
    """Return reverse pivots and cyclic indices of dependent rows."""
    basis = []
    span = []
    factors = []
    for i in reversed(range(len(rows))):
        r = rows[i]
        assert all(v % powers[i] == 0 for v in r)
        if idx([r]+basis, len(basis)+1):
            basis.append(r)
        else:
            old = idx(span, len(basis))
            new = idx(span+[r], len(basis))
            assert new and old % new == 0
            index = old // new
            assert index % 3**max(0, lengths[i]-K) == 0
            factors.append((i, index))
        span.append(r)
    dep = {i for i, _ in factors}
    factor = prod(m for _, m in factors)
    assert idx(basis, len(basis)) == factor*idx(span, len(basis))
    binary = prod(p for i, p in enumerate(powers) if i not in dep)
    for m in minors(basis, len(basis)):
        assert m % factor == 0 and m % binary == 0
        if m:
            assert m*(2*3**K)**len(rows) >= 3**sum(lengths)
    return len(basis), len(dep)


def path(x, n):
    out = []
    g = n+1
    for i in range(n+1):
        out.append((x, g, x << g))
        raw = 3*x+1
        a = (raw & -raw).bit_length()-1
        b = (3**(i+1)).bit_length() - (3**i).bit_length()
        x = raw >> a
        g += a-b
    return out


def trial(rng, n, mode):
    p = path(rng.randrange(1, 2**15, 2), n)
    q = path(rng.randrange(1, 2**15, 2), n)
    if p[-1][0] == q[-1][0]:
        return (0, 0)
    r = [yy[1]-xx[1] for xx, yy in zip(p, q)]
    G = max(map(abs, r))
    times = [0]+[i for i in range(1, n) if r[i] != r[i-1]]+[n]
    k = len(times)-1
    ls = [v-u for u, v in zip(times, times[1:])]
    b = [(3**t).bit_length()-1 for t in times]
    ps = [1 << (v-u) for u, v in zip(b, b[1:])]
    assert prod(ps) == 2**b[-1]
    assert all(3**l <= 2*m for l, m in zip(ls, ps))
    w = [r[t] for t in times[:-1]]

    def projection(xy, slope):
        x, y = xy
        return (y << G) - (x << (G+slope))

    columns = [[(p[t][2], q[t][2]) for t in times]]
    # A pure y direction has no exceptional slope. The second mode
    # specializes to a slope that really occurs in the test.
    if mode:
        y = 1 << (G+w[0])
        x = 1 << G
    else:
        x, y = 0, 1
    columns.append([(x*3**t << (b[-1]-j), y*3**t << (b[-1]-j))
                    for t, j in zip(times, b)])
    for _ in range(rng.randrange(3)):
        z = [(0, 0)]
        for i in range(k):
            s, t = z[-1]
            f = rng.randrange(-5, 6) << b[-1]
            assert s % ps[i] == t % ps[i] == 0
            z.append((3**ls[i]*(s//ps[i])+(f << G),
                      3**ls[i]*(t//ps[i])+(f << (G+w[i]))))
        columns.append(z)

    rows = []
    lengths = []
    powers = []
    offsets = []
    for i in range(k):
        row = [projection(z[i], w[i]) for z in columns]
        after = [projection(z[i+1], w[i]) for z in columns]
        assert all(ps[i]*v == 3**ls[i]*u for u, v in zip(row, after))
        assert row[0] != 0
        if not row[1]:
            continue
        # The homogeneous coordinate has valuation exactly
        # t_i + v3(2^G(y-w_i*x)).
        m = abs(projection((x, y), w[i]))
        v = 0
        while m % 3 == 0:
            v += 1
            m //= 3
        div = 3**(times[i]+v)
        assert row[1] % div == 0 and row[1] % (3*div)
        rows.append(row)
        lengths.append(ls[i])
        powers.append(ps[i])
        offsets.append(v)
    return classify(rows, powers, lengths, max(offsets, default=0))


def inverse_check():
    """All minors of a normalized triangular propagation matrix."""
    n = 7
    scales = [Fraction(3**i, 2**((3**i).bit_length()-1)) for i in range(n)]
    matrix = [[a/b if j <= i else 0 for j, b in enumerate(scales)]
              for i, a in enumerate(scales)]
    count = 0
    for size in range(n+1):
        for rows in combinations(range(n), size):
            for cols in combinations(range(n), size):
                base = [[int(j <= i) for j in cols] for i in rows]
                assert abs(det(base)) <= 1
                for a, i in enumerate(rows):
                    for b, j in enumerate(cols):
                        assert matrix[i][j]*scales[j] == base[a][b]*scales[i]
                count += 1
    return count


if __name__ == "__main__":
    rng = Random(13)
    results = [trial(rng, n, m)
               for n in range(4, 11) for m in (0, 1) for _ in range(70)]
    ranks, counts = map(sum, zip(*results))
    assert (ranks > 1000 and counts > 1000)
    print("samples, independent rows, dependent rows", len(results), ranks, counts)
    print("inverse minors", inverse_check())
