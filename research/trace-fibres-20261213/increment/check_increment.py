"""Exact arithmetic checks for INCREMENT.md. Run with Python 3.10+."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations_with_replacement, product
from math import prod

LO, HI = Q(1584962, 10**6), Q(1584963, 10**6)
B, D = 100, 10000
DEPTH = 50
GRID = 512
Z = Q(114945, 100000), Q(7692, 10000)
CLOCK = ((8, 9), (4, 3))
DIGITS = ((0, 2, -2, 3, -3, 5, -5), (0, 1, -1))
# First entry divided by B, last two entries divided by D.
ROW = (
    ( 534, 5, 4461, 5799),
    ( 527, 5, 4393, 5415),
    ( 602, 5, 4083, 5572),
    ( 641, 5, 3895, 5498),
    ( 666, 5, 3759, 5378),
    ( 693, 5, 3632, 5248),
    ( 817, 4, 3217, 4825),
    ( 867, 4, 3089, 4673),
    ( 914, 4, 2941, 4522),
    ( 801, 4, 2952, 4562),
    ( 980, 4, 2662, 4255),
    (1089, 4, 2478, 4055),
    (1162, 4, 2330, 3889),
    (1400, 3, 1908, 3395),
    (1535, 3, 1764, 3215),
    (1687, 3, 1624, 3036),
    (1860, 3, 1487, 2855),
    (2058, 3, 1353, 2674),
    (2295, 3, 1222, 2492),
    (2600, 3, 1093, 2305),
    (3041, 3,  963, 2111),
    ( 100, 3,  700, 1688),
)


def log_up(t):
    """Upper bound for log_2 of a positive rational by upward rounding."""
    a, b = t.numerator, t.denominator
    j = a.bit_length() - b.bit_length()
    a <<= max(0, -j)
    b <<= max(0, j)
    if a < b:
        j -= 1
        a *= 2
    assert b <= a < 2*b
    u = 1 << 90
    r = -(-u*a//b)
    for _ in range(28):
        r = -(-r*r//u)
        j *= 2
        if r >= 2*u:
            j += 1
            r = (r+1)//2
        assert u <= r <= 2*u
    return Q(j+1, 1 << 28)


@lru_cache(None)
def envelope(m):
    ans = []
    for i in range(GRID):
        a, b = Q(i*i, GRID**2), Q((i+1)**2, GRID**2)
        c = (a+b)/2
        h = log_up((m-1)/c)
        g = log_up(1/(1-c))
        for x in (a, b):
            ans.append((x*h+(1-x)*g, x*(2-m*x/(m-1))))
    return ans


def entropy(m, beta, end):
    q = Q(m-1, m)
    if end:
        return max(0, -beta*q)
    if beta <= 0:
        return log_up(Q(m))-beta*q
    return max(h-beta*z for h, z in envelope(m))


def canonical(v):
    w = sorted(v)
    return min(tuple(t-w[0] for t in w), tuple(w[-1]-t for t in reversed(w)))


@lru_cache(None)
def graph(k):
    limit = {3: 9, 4: 7, 5: 7}[k]
    states = sorted({canonical((0,)+r)
                     for r in combinations_with_replacement(range(limit+1), k-1)})
    index = {v: i for i, v in enumerate(states)}
    assert states[0] == (0,)*k
    ops = {}
    # Store integer polynomials, with X marking a nonzero signed digit.
    # Retain a separate overflow index for exact calculations on short words.
    for c in range(2):
        b, m = CLOCK[c]
        pairs = defaultdict(Counter)
        for d, e in product(DIGITS[c], repeat=2):
            pairs[d-e][(d != 0)+(e != 0)] += 1
        groups = defaultdict(list)
        for d in pairs:
            groups[d % m].append(d)
        rows = []
        for v in states:
            row = Counter()
            for r in groups:
                choices = [groups[(r-b*t) % m] for t in v]
                for ds in product(*choices):
                    u = tuple((b*t+d-ds[0])//m for t, d in zip(v, ds))
                    z = index.get(canonical(u), -1)
                    powers = {0: 1}
                    for d in ds:
                        new = Counter()
                        for a, x in powers.items():
                            for i, y in pairs[d].items():
                                new[a+i] += x*y
                        powers = new
                    for a, x in powers.items():
                        row[z, a] += x
            rows.append(row)
        ops[c] = rows
    return ops


def specialize(k, digits):
    ops = {}
    for c, rows in graph(k).items():
        for freeze in (False, True):
            d = 0 if freeze else digits[c]
            v = [d**i * D**(2*k-i) for i in range(2*k+1)]
            w = []
            for row in rows:
                out = Counter()
                for (j, i), a in row.items():
                    out[j] += a*v[i]
                w.append({j: a for j, a in out.items() if a})
            ops[c+2*freeze] = w
    return ops


def short_row(ops, word):
    # From newest letter to oldest one.
    v = {0: 1}
    for c in word:
        w = Counter()
        for i, x in v.items():
            for j, y in ops[c][i].items():
                assert j >= 0
                w[j] += x*y
        v = w
    return Counter(v)


def quotient(p, q):
    g = Q(p[0], q[0])
    for _ in range(len(p)+3):
        entries = [i for i in p if i == 0 or p[i] > g*q[i]]
        g1 = Q(sum(p[i] for i in entries), sum(q[i] for i in entries))
        if g1 <= g:
            assert p[0]-g*q[0]+sum(max(0, p[i]-g*q[i]) for i in p if i) <= 0
            return g
        g = g1
    raise ArithmeticError("quotient")


def rates_any(ops, k):
    g = [Q(0), Q(0)]
    # Last T is only ever preceded by two R's. No two T's touch.
    for c, d, e in ((0,0,0), (0,0,1), (0,1,0), (1,0,0)):
        for v, w in product((0,2), repeat=2):
            tail = (d+v,e+w)
            p, q = short_row(ops, (c,)+tail), short_row(ops, tail)
            g[c] = max(g[c], quotient(p, q))
    return [log_up(t/D**(2*k))/(k+1) for t in g]


def apply(x, word, ops):
    for c in word:
        y = [sum(a*x[max(0, j)] for j, a in row.items()) for row in ops[c]]
        x = [min(t, y[0]) for t in y]
    return x


def check_direct(k, digits, ops):
    for word in ((0,), (1,), (0,0), (1,0), (0,1)):
        p = {0: 1}
        m = b = 1
        for c in word:
            x = Counter()
            bb, mm = CLOCK[c]
            for i, a in p.items():
                for d in DIGITS[c]:
                    x[(i*mm+b*d) % (mm*m)] += a*(digits[c] if d else D)
            p = x
            b *= bb
            m *= mm
        r = Counter()
        for u, w in product(p, repeat=2):
            r[(u-w) % m] += p[u]*p[w]
        target = sum(t**k for t in r.values())
        assert target == sum(short_row(ops, word[::-1]).values())
        assert target == apply([1]*len(ops[0]), word, ops)[0]


def rates_full(ops, k):
    words = ["RTRRTRR", "RTRRTRRTRRRTRRTRRRTRRTRR"]
    words = [tuple("RT".index(z) for z in s) for s in words]
    for v, n, a in zip(words, (12,41), (19,65)):
        assert prod(CLOCK[c][1] for c in v) == 3**n
        assert prod(CLOCK[c][0] for c in v) == 2**a
    x = apply([1]*len(ops[0]), words[1], ops)
    g = []
    for word in words:
        y = apply(x, word, ops)
        r = max(Q(v, u) for u, v in zip(x, y) if u)
        assert all(v <= r*u for u, v in zip(x, y))
        g.append(log_up(r/D**(2*k*len(word)))/(k+1))
    return g


def inputs():
    data = []
    for i, (t, k, dr, dt) in enumerate(ROW, 59):
        digits = dr, dt
        ops = specialize(k, digits)
        if i in (59,65,72):
            check_direct(k, digits, ops)
        v = [log_up(Q(D, d))*(2*k)/(k+1) for d in digits]
        r = Q(t, B)
        a, b = rates_any(ops, k), rates_full(ops, k)
        def cost(x, end):
            h = [r*Z[c]+entropy(3-c, r*(Z[c]-x*v[c]), end) for c in range(2)]
            return [h[c]+r*x*a[c] for c in range(2)]+h+[r*x*u for u in b]
        end = i == 80
        assert not end or r == 1
        data.append((r, cost(1-Q(i,B), end), cost(1-Q(i+1,B), end)))
    return data


def verify():
    assert 2**1584962 < 3**(10**6) < 2**1584963
    assert len(ROW) == 22
    data = inputs()
    f = [HI,1,HI,1,0,0]
    f = [x*Q(59,B) for x in f]
    L = Q(1)
    n = B*DEPTH
    for r, a, b in data[:-1]:
        for l in range(DEPTH):
            c = [u+(v-u)*l/DEPTH for u, v in zip(a, b)]
            f = [(1+r/n)*x+y/n for x, y in zip(f, c)]
            L *= 1+r/n
    end = data[-1][1]
    u, v, x, y, t, z = [(a+b)/(2*L) for a, b in zip(f, end)]
    print("Free-letter bounds", float(u), float(v))
    assert u < Z[0] and v < Z[1]
    for g in (LO, HI):
        r = ((2-g)*x + (2*g-3)*y + (65-41*g)*t + (12*g-19)*z)/g
        print("Endpoint", g, "period exponent", float(r))
        assert r < Q(382408,1000000)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify()
