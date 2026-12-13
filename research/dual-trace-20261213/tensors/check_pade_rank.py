"""Small exact controls for PADE_RANK.md, Python 3.11, no packages."""

from fractions import Fraction as F
from itertools import product


def div_test():
    """Recover prescribed quotients over Z, including negative terms."""
    count = 0
    for a, b in [(3, 2), (7, 4), (9, 8), (27, 16)]:
        for g in product(range(-2, 3), repeat=5):
            f = [a*u-b*v for u, v in zip((0,)+g, g+(0,))]
            z = F(b, a)
            assert not sum(t*z**i for i, t in enumerate(f))
            u = 0
            got = []
            for t in f:
                u, r = divmod(a*u-t, b)
                assert not r
                got.append(u)
            assert got == list(g)+[0]
            assert (a-b)*max(map(abs, g)) <= max(map(abs, f))
            count += 1
    return count


def coeff(y, a, b):
    f = [b*v-a*u for u, v in zip(y, y[1:])]
    h = f[:]
    h[0] += a*y[0]
    z = F(b, a)
    assert sum(t*z**i for i, t in enumerate(h)) == a*z**len(f)*y[-1]
    return f, h


def trajectory(x, steps):
    xs = [x]
    for _ in range(steps):
        x = (3*x+1)//2 if x % 2 else x//2
        xs.append(x)
    return xs


def orbit_test():
    count = 0
    for x in range(1, 513):
        xs = trajectory(x, 100)
        for b in [0, 1, 37]:
            k = 1
            h = []
            for u in xs[b:-1]:
                h.append(k if u % 2 == 0 else 0)
                if h[-1]:
                    k *= 3
            h[0] += xs[b]+1
            z = F(2, 3)
            v = sum(t*z**i for i, t in enumerate(h))
            assert v == z**len(h)*k*(xs[-1]+1) >= xs[b]+1
            count += 1
    return count


def block_test():
    count = 0
    n = 19
    for x in range(1, 97):
        for p, q in [(1, 1), (3, 2), (4, 3), (11, 7), (19, 12), (8, 6)]:
            a, b = 3**q, 2**p
            assert a > b
            xs = trajectory(x, n*p)
            blocks = xs[::p]
            words = [tuple(t % 2 for t in xs[i*p:(i+1)*p]) for i in range(n)]
            grades = list(map(sum, words))
            j = sum(g != q for g in grades)
            d = [b*v-3**g*u for u, v, g in zip(blocks, blocks[1:], grades)]
            assert all(0 <= t <= 3**p for t in d)
            e = [t if g == q else 0 for t, g in zip(d, grades)]+[0]
            lift = [p*j+i*q-sum(grades[:i]) for i in range(n+1)]
            assert all(0 <= t <= 2*p*j for t in lift)
            y = [3**k*((a-b)*u+s) for k, u, s in zip(lift, blocks, e)]
            f, _ = coeff(y, a, b)
            for i, t in enumerate(f):
                assert t == 3**lift[i+1]*(
                    (a-b)*d[i]+b*e[i+1]-3**grades[i]*e[i])
                assert (not t or grades[i] != q or i == n-1
                        or words[i] != words[i+1])
                assert F(b, a)**(n-i)*y[-1] >= F(y[i], a*a)
            count += 1
    return count


def prefixes(cuts, a, b, u, width, row):
    """Exact unrounded strict prefix inequality, with no logs."""
    out = set()
    for s, t in zip(cuts, cuts[1:]):
        scale = a**width*u
        limit = b**(t-s) if row else F(a, b)**(t-s)
        for i in range(s, t):
            if scale >= limit:
                break
            out.add(i)
            scale *= a
    return out


def rank2(coeffs, cols, rows):
    """A certified lower bound on rational rank, via reduction mod 2."""
    pivots = {}
    for t in sorted(rows):
        v = sum((coeffs[t-i] & 1) << k for k, i in enumerate(cols) if i <= t)
        while v:
            k = v.bit_length()
            if k not in pivots:
                pivots[k] = v
                break
            v ^= pivots[k]
    return len(pivots)


def matrix_test():
    n = 1600
    a, b = 3, 2
    tests = []
    for start, v in [(0, F(17, 13)), (83, F(13, 8))]:
        y = []
        w = v*F(a, b)**start
        for _ in range(n+1):
            y.append(round(w))
            w *= F(a, b)
        f, h = coeff(y, a, b)
        assert max(map(abs, f)) <= 2
        u = F(a, b)**start
        height = 1
        while (sum(map(abs, h)) > u*a**height or
               sum(map(abs, h[1:])) > a**height):
            height += 1
        assert a*F(b, a)**n*y[-1] >= u
        for pcuts, qcuts in [
                ([0, n], [0, n]),
                ([0, n], [0, 317, 943, n]),
                ([0, 592, n], [0, 819, n])]:
            p = prefixes(pcuts, a, b, u, 0, True)
            cols = prefixes(qcuts, a, b, 1, 0, False)
            if u > 1:
                cols &= p
            rows = set(range(n))-p
            d = 32
            width = d+2*height+5
            pp = prefixes(pcuts, a, b, u, width, True)
            cc = cols & prefixes(qcuts, a, b, 1, width, False)
            if u > 1:
                cc &= pp
            rr = set(range(n))-pp
            rank = rank2(h, sorted(cols), rows)
            narrow = rank2(h, sorted(cc), rr)
            m = len(pcuts)+len(qcuts)-2
            assert d*len(cc) <= (d+height+1)*narrow
            assert len(cols-cc) <= m*width and len(rr-rows) <= m*width
            assert d*(len(cols)-rank) <= 2*d*m*width+len(cols)*(height+1)
            tests.append((len(cols), rank, len(cc), narrow))
    return tests


if __name__ == "__main__":
    print("divisions", div_test())
    print("even departure identities", orbit_test())
    print("aligned block identities", block_test())
    print("columns and rank mod 2, original and narrowed", matrix_test())
