"""Finite consistency tests for the arithmetic, coding and growth formulas.

Run from this directory with python3 -B check_trace.py. Pure Python 3.10+.
These checks neither use nor validate any asymptotic threshold.
"""
from collections import Counter
from itertools import product
from random import Random


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def spell(x, n):
    bits = []
    D = 0
    for i in range(n):
        bit = x & 1
        D = D * (1+2*bit) + (bit << i)
        bits.append(bit)
        x = step(x)
    return bits, D, x


def check_cells():
    count = 0
    for n in range(1, 13):
        inverse = set()
        for x in range(1 << n):
            w, D, y = spell(x, n)
            inverse.add(tuple(w))
            q = sum(w)
            assert (y << n) == 3**q*x + D
            assert D * 2**q < (3**q << n)
            for b, s, K in [(0, 1, 2), (min(n, 2), 3, 0), (n, 2, 1)]:
                mod = 3**(q+K)
                r = D * pow(2, -n-s, mod) % mod
                num = (r << s) - y
                d, rem = divmod(num, 3**q)
                assert not rem
                assert (d*3**q + y) % (1 << s) == 0
                assert ((d << n) + x) % (3**K) == 0
                # Compare the exact phase and the cell coordinate before
                # rounding, allowing the small intercept and circle wrap.
                assert ((r << (n+s)) - (d << n)*3**q) == x*3**q + D
                assert (x >> (n-b)) == (x*3**q << b)//(3**q << n)
                count += 1
        assert len(inverse) == 1 << n
    return count


def center(a, b, h):
    g = h * pow(2, -a, 3**b) % 3**b
    if 2*g > 3**b:
        g -= 3**b
    return g << a


def val(x, p):
    assert x
    i = 0
    while x % p == 0:
        x //= p
        i += 1
    return i


def one_trace(B, b0, h, off, shift):
    L = len(B)
    a = [2*(L-i) + off for i in range(L+1)]
    b = [b0]
    for inc in B:
        b.append(b[-1]+inc)
    U = [center(i, j, h) for i, j in zip(a, b)]
    z = []
    for i in range(L):
        carry, rem = divmod(U[i+1]-U[i], 3**b[i] << a[i+1])
        assert rem == 0 and abs(carry) <= 6
        if all(14*abs(U[j]) <= (3**b[j] << a[j]) for j in [i, i+1]):
            assert carry == 0
        z.append(carry)
    last = {u: i for i, u in enumerate(U)}
    t = []
    i = 0
    while U[i] != U[L]:
        t.append(last[U[i]])
        i = t[-1]+1
    assert len(set([U[k] for k in t]+[U[L]])) == len(t)+1
    assert sum(z[k]*(3**b[k] << a[k+1]) for k in t) == U[L]-U[0]
    if not t:
        return 0, 0, 0
    count_round = 0
    loops = sum(U[i+1] != U[i] for i in range(L)) - len(t)
    k = L.bit_length()
    levels = [min(k, val(j+shift, 2)) if j+shift else k for j in range(L+1)]

    def encode(tr):
        nonlocal count_round
        if len(tr) == 1:
            return z[tr[0]]
        levels_here = [max(levels[x+1:y+1]) for x, y in zip(tr, tr[1:])]
        cut = 1 + levels_here.index(max(levels_here))
        assert tr[-1]-tr[0] < (2 << max(levels_here))
        x, y = tr[cut-1:cut+1]
        q = (y-x).bit_length()-1
        M = 1 << max(0, q-3)
        D = U[tr[-1]+1]-U[tr[0]]
        da = a[x+1]//M - val(D, 2)//M
        db = b[y]//M - val(D, 3)//M
        count_round += M > 1
        return q, da, db, encode(tr[:cut]), encode(tr[cut:])

    code = encode(t)
    a0 = a[0]

    def decode(left, right, node):
        D = right-left
        if isinstance(node, int):
            d = a0-val(D, 2)+val(node, 2)
            assert d % 2 == 0
            return [(d//2-1, val(D, 3)-val(node, 3), node)]
        q, da, db, l, r = node
        M = 1 << max(0, q-3)
        aa = M * (val(D, 2)//M + da)
        bb = M * (val(D, 3)//M + db)
        pivot = center(aa, bb, h)
        return decode(left, pivot, l) + decode(pivot, right, r)

    assert decode(U[0], U[L], code) == [(j, b[j], z[j]) for j in t]
    return len(t), count_round, loops


def check_traces():
    rng = Random(251)
    stats = Counter()
    for length in range(1, 7):
        for B in product(range(3), repeat=length):
            for h in [-51, -3, 1, 32, 1537]:
                t, r, e = one_trace(B, 1, h, 4, 3)
                stats.update(paths=1, kept=t, rounded=r, erased=e)
    for _ in range(200):
        B = rng.choices([0, 1, 2], weights=[1, 2, 1], k=80)
        for h in (rng.randrange(1, 2**50), 3**60, (1 << 105) * 5, 1):
            t, r, e = one_trace(B, 10, h, 8, rng.randrange(128))
            stats.update(paths=1, kept=t, rounded=r, erased=e)
    # Include a constructed long gap with a prescribed center.
    for B, b, h in [([1]*80, 30, 2**148+3**91), ([1, 0, 2, 2, 1], 3, 2**16*5)]:
        t, r, e = one_trace(B, b, h, 8, 4)
        stats.update(paths=1, kept=t, rounded=r, erased=e)
    assert stats["rounded"] > 0 and stats["erased"] > 0
    return dict(stats)


def check_ancestors(n=16):
    # Build the exact unlimited-time comparison for this finite range.
    # Reaching a value with a stored continuation suffices to stop.
    least = {}
    growth = []
    winners = []
    for x in range(1, 2**n):
        y = x
        high = True
        for _ in range(n):
            y = step(y)
            high &= y > x
        if high:
            growth.append(x)
            if y not in least:
                winners.append(x)
        v = x
        while v not in least:
            least[v] = x
            v = step(v)
    assert least[1] == least[2] == 1
    assert winners == [x for x in growth if least[spell(x, n)[2]] == x]
    for k in range(1, 5):
        # Independent leading-zero restriction and actual iteration.
        direct = []
        win = []
        for x in range(1, 2**(n-k)):
            _, _, y = spell(x, n)
            if all(spell(x, i)[2] > x for i in range(1, n+1)):
                direct.append(x)
                if least[y] == x:
                    win.append(x)
        assert direct == [x for x in growth if x < 2**(n-k)]
        assert win == [x for x in winners if x < 2**(n-k)]
        print(f"n={n} leading zeros={k} G={len(direct)}/{len(growth)} "
              f"A={len(win)}/{len(winners)}")


if __name__ == "__main__":
    assert __debug__
    print("phase identities", check_cells())
    print("traces", check_traces())
    check_ancestors()
