"""Finite certificates for Final.md. Python 3.10+, no third-party dependencies."""
from itertools import product

P = "11111000100110"
A = "100110"
E = ("111011011101011100110", "100011010011000100110",
     "111110001001111100110", "111110000101100100110",
     "111011100110000100110", "111000111011000100110",
     "111000101111000100110", "1111011",
     "111110001001111111000", "111110000100011111010")
G = (6, 6, 20, 20, 20, 20, 20, 20, 6, 6)
D = (8, -6, 8, 8, 8, 8, 8, -6, 8, 8)
W = 15912
SILENT = (0, 3, 19, 6)
READ = ((-7, -13, -5, -4, -3, -2, -8),
        (-7, -6, -5, -11, -10, -2, -8),
        (-14, -13, -5, -4, -10, -9, -8))


def row(w):
    return "".join(str(110 >> int(w[i:i+3], 2) & 1) for i in range(len(w)-2))


def raw(w, t):
    # No bit packing for the local certificates.
    for _ in range(t):
        w = row(w)
    return w


def packed(w, t):
    # Faster equivalent rule for the additional long replay.
    x = int(w[::-1], 2)
    for _ in range(t):
        x = (x | x << 1) & ~(x & x << 1 & x << 2)
    return format((x >> (2*t)) & ((1 << (len(w)-2*t))-1),
                  "0%db" % (len(w)-2*t))[::-1]


def render(parts, margin):
    """Pad a list of defects (zero-based position, word) by the periodic P."""
    start = parts[0][0] - margin*len(P)
    w = ""
    for x, word in parts:
        gap = x - start - len(w)
        assert gap >= 0 and gap % 14 == 0
        w += P*(gap//14) + word
    return start, w + P*margin


def identity(inputs, outputs, ticks=1, direct=True):
    """Bi-infinite equality in the frame receding 44 sites each 60 rows."""
    start, w = render(inputs, 20*ticks)
    end, v = render(outputs, 20*ticks)
    got = (raw if direct else packed)(w, 60*ticks)
    start += 76*ticks
    lo, hi = max(start, end), min(start+len(got), end+len(v))
    # Include > one full ether period in each undisturbed tail.
    assert lo < min(inputs[0][0]-44*ticks, outputs[0][0])-14
    assert hi > max(inputs[-1][0]+len(inputs[-1][1])+76*ticks,
                    outputs[-1][0]+len(outputs[-1][1]))+14
    assert got[lo-start:hi-start] == v[lo-end:hi-end], (inputs, outputs)


def local_tests():
    for s in product("01", repeat=6):
        w = "".join(s)
        assert raw("0"+w, 3) == raw("1"+w, 3)
    for s in product("01", repeat=7):
        w = "".join(s)
        assert raw(w, 3) == packed(w, 3)
    identity([(0, P)], [(0, P)])
    identity([(0, A)], [(56, A)])
    for i, e in enumerate(E):
        identity([(0, e)], [(0, e)])
        g, d, new = G[i], D[i], E[(i+1) % 10]
        for r in range(3):
            identity([(0, A), (g+56*r, e)],
                     [(g+d, new), (49, A)] if r == 0
                     else [(56, A), (g+56*r, e)])
            identity([(g+d, new), (49+56*r, A)],
                     [(g+d, new), (49+56*(r+1), A)])
    s, w = render([(0, A)], 24)
    assert raw(w, 3) == w[1:-5]
    for b in range(3):
        y = raw(w, b)
        for i, u in enumerate(READ[b]):
            assert u % 7 == i
            assert y[u-s-2*b] != y[u+56-s-2*b]
    print("Local rule, 72 spatial identities, 3-step drift and 21 sample offsets passed")


def coordinates(bit):
    x = W-160
    a = []
    for i in range(20):
        a.append(x - (56*bit if i == 5 else 0))
        p = 50 if 3 <= i < 6 else 8
        x += D[i % 10] + G[i % 10] - G[(i+1) % 10] - 56*p
    assert x == -160
    return a


def tape(bit, site=None):
    xs = coordinates(bit)
    w = ""
    for x in xs[::-1]:
        assert x-len(w) >= 14 and (x-len(w)) % 14 == 0
        w += P*((x-len(w))//14) + A
    assert (W-len(w)) % 14 == 0
    w += P*((W-len(w))//14)
    if site is not None:
        j = xs[site]
        assert w[j-4:j+2] == "011010"
        w = w[:j-2] + "01" + w[j:]
        assert w[j-4:j+2] == "010110"
    return w


def counts(w):
    return w.count("0"), w.count("1")


def swapped_suffices(x, y):
    # Move the next required bit to the left by adjacent swaps.
    z = list(x)
    for i, b in enumerate(y):
        for j in range(z.index(b, i)-1, i-1, -1):
            assert z[j] != z[j+1]
            z[j], z[j+1] = z[j+1], z[j]
            yield counts(z[j+2:])
    assert "".join(z) == y


def cross(a, b, c):
    return (b[0]-a[0])*(c[1]-a[1]) - (b[1]-a[1])*(c[0]-a[0])


def geometry_tests():
    w, v = tape(0), tape(1)
    assert len(w) == len(v) == W and counts(w) == counts(v)
    for site in SILENT:
        y = tape(0, site)
        assert counts(w) == counts(y) and row(w) == row(y)
        assert w[:2] == y[:2] and w[-2:] == y[-2:]
    xs = coordinates(0)
    j = xs[5]-56
    assert w[:j]+A+P*4+w[j+62:] == v
    assert w[j:j+62] == P*4+A
    a, b = counts(w[j+62:])
    loc = list(swapped_suffices(A+P, P+A))
    assert len(loc) == 14
    targets = [(a+6*i+x, b+8*i+y) for x, y in loc for i in range(4)]
    hull = [counts(w[xs[i]:]) for i in SILENT]
    assert len(hull) == len(set(hull)) == 4
    edges = list(zip(hull, hull[1:]+hull[:1]))
    assert all(cross(x, y, z) > 0 for x, y in edges for z in hull if z != x and z != y)
    gap = min(cross(x, y, z) for x, y in edges for z in targets)
    assert gap == 100
    print("Data coordinates", xs, "block counts", counts(w))
    print("Silent suffix counts", hull, "56 swap vectors enclosed, minimum determinant", gap)


def short_train():
    # An extra simultaneous train replay with all ten local phases represented.
    xs = [0]
    for j in range(11):
        xs.append(xs[-1]+D[j%10]+G[j%10]-G[(j+1)%10]-56*8)
    ys = [6+56*6+441*j for j in range(4)]
    first = [(x, A) for x in reversed(xs)] + [(y, E[0]) for y in ys]
    n = 6 + 8*(len(xs)-1+len(ys)-1) + 5
    dx = 56*n-7*len(ys)
    dy = sum(D[i%10] for i in range(len(xs)))
    last = [(y+dy, E[len(xs)%10]) for y in ys] + [(x+dx, A) for x in reversed(xs)]
    identity(first, last, n, direct=False)
    print("Direct 12-by-4 interaction train passed at", 60*n, "generations")


def index_test():
    # Arithmetic only. The proof of the full train uses the local tests above.
    for w in (1, 2, 7, 32):
        N = 4*W*w
        for r in range(60):
            s, t = divmod(r, 3)
            d = 60*N+r
            cut = 20*N+w*W
            for j in range(w):
                x = 20*N+j*W+8820
                u = READ[t][(20*N+s+2*t-x) % 7]
                m = (x-20*N-s-2*t+u)//7
                assert 1 <= m <= N//28
                assert 6 + 286*w + 8*m < N
                assert cut+182+441*(m-1)+21 < 2*d+1
                assert x+100*N-7*m+5*s+u == 2*d
    print("Query positions and timing checks passed for every depth residue")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("assertions must be enabled")
    local_tests()
    geometry_tests()
    short_train()
    index_test()
