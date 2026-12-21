"""Exact finite checks for DECODER, SKIP and NATIVE. No asymptotic inference.

The simulations use deliberately small thresholds to exercise the logic.
Both decoders can return a wrong answer at these parameters. They never see
the reference path. Diagnostics compare their trials to it afterwards.
"""
from collections import Counter
from itertools import product
from random import Random


def path(x, n):
    vals, counts = [x], [0]
    for _ in range(n):
        w = x & 1
        x = ((1+2*w)*x+w)//2
        vals.append(x)
        counts.append(counts[-1]+w)
    return vals, counts


def spell(w):
    D, q = 0, 0
    for i, e in enumerate(w):
        D = D*(1+2*e)+(e << i)
        q += e
    return -D*pow(3, -q, 1 << len(w)) % (1 << len(w))


def minimum(n):
    k, a = 0, 1
    while a < 1 << n:
        a *= 3
        k += 1
    return k


def rotated_sample(n, rng):
    k = minimum(n)
    w = [1]*k+[0]*(n-k)
    rng.shuffle(w)
    a = b = 1
    pos = 0
    # Ratios compared with the most recent strict minimum.
    for i, e in enumerate(w):
        a *= 1+2*e
        b *= 2
        if a < b:
            a = b = 1
            pos = i+1
    return spell(w[pos:]+w[:pos])


def above(q, i, h):
    return 3**q > 1 << (i+h)


def guess(j, h):
    a = minimum(j+h)
    if above(a, j, h):
        a -= 1
    if 0 <= a <= j and above(a, j, h-1):
        return a
    return None


def typical(counts, bound):
    for i, q in enumerate(counts):
        if not (1 << i) <= (3**q << bound) <= (1 << (i+2*bound)):
            return False
    return True


def trials(Xi, i, q, j, a, width):
    # V=3^(a-q) Xi / 2^(j-i), and (3) of DECODER at i=m.
    assert a >= q
    t = 3**(a-q)*Xi
    scale = 1 << (j-i)
    return range((t+scale-1)//scale, t//scale+width+1)


def two_ends(x, n, h, m, width, score_cap):
    v, c = path(x, m)
    for r in range(m, (h+1)//2-1, -1):
        j = n-r
        a = guess(j, h)
        if a is None or a < c[-1]:
            continue
        for t in trials(v[-1], m, c[-1], j, a, width):
            y, z = path(t, r)
            if (1 << n) < 3**(a+z[-1]) <= (score_cap << n) and typical(z, 2*int_ceiling(r)):
                return (a+z[-1], y[-1]), (j, a, t)
    return None, None


def int_ceiling(r):
    k = 0
    while k**3 < r*r:
        k += 1
    return k


def skip(x, n, H, L, window):
    i = q = 0
    log = []
    while i < n:
        if n-i <= L:
            v, c = path(x, n-i)
            return (q+c[-1], v[-1]), log
        if not above(q, i, H):
            v, c = path(x, 1)
            x, q, i = v[-1], q+c[-1], i+1
            continue
        found = False
        for j in range(i+1, n-L+1):
            a = guess(j, H)
            if a is None or a < q:
                continue
            for t in trials(x, i, q, j, a, n):
                y, z = path(t, L)
                if typical(z, window):
                    log.append((i, q, x, j, a, t))
                    i, q, x = j+L, a+z[-1], y[-1]
                    found = True
                    break
            if found:
                break
        if not found:
            return None, log
    return (q, x), log


def verify_crossing(v, c, i, H):
    """If a crossing occurs, force the actual state into the candidate list.
    Check (1) and the short advertised list of offsets through that crossing.
    """
    n = len(v)-1
    assert above(c[i], i, H)
    for j in range(i+1, n+1):
        if not above(c[j], j, H):
            assert guess(j, H) == c[j]
            assert v[j] in trials(v[i], i, c[i], j, c[j], n)
            return j
        a = guess(j, H)
        if a is None or a < c[i]:
            continue
        d = c[j]-a
        assert d > 0
        base = 3**(a-c[i])*v[i]
        diff = (v[j] << (j-i))-3**d*base
        assert 0 <= 3*diff <= (n*3**d << (j-i))
        for t in trials(v[i], i, c[i], j, a, n):
            offset = v[j]-3**d*t
            assert abs(offset) <= 2*n*3**d
            assert offset % (3**d) == v[j] % (3**d)
    return None


def check_samples():
    rng = Random(251)
    total = Counter()
    failure = None
    for n, times in [(64, 120), (128, 100)]:
        for _ in range(times):
            x = rotated_sample(n, rng)
            v, c = path(x, n)
            assert min(v[1:]) > x and c[n] == minimum(n)
            ref = (c[n], v[n])
            prediction, witness = two_ends(x, n, 3, n//4, 8, 2)
            total["end_"+("ok" if prediction == ref else "miss")] += 1
            pred, log = skip(x, n, 3, 12, 2)
            total["restart_"+("ok" if pred == ref else "miss")] += 1
            for i, q, Xi, j, a, t in log:
                if (Xi, q) != (v[i], c[i]):
                    break
                cross = verify_crossing(v, c, i, 3)
                assert cross
                if cross <= n-12 and typical(path(v[cross], 12)[1], 2):
                    assert j <= cross
                y, z = path(t, 12)
                du = a+z[-1], y[-1]
                merged = du == (c[j+12], v[j+12])
                if not merged and failure is None:
                    failure = x, i, j, t, du, (c[j+12], v[j+12])
                if (a, t) != (c[j], v[j]):
                    total["merged" if merged else "spurious"] += 1
                total["verified_possible"] += 1
            if witness:
                j, a, t = witness
                y, z = path(t, n-j)
                assert (a+z[-1], y[-1]) == prediction
    assert failure is not None and total["merged"] > 0
    print("compressed parameters", dict(total))
    print("spurious trial (X, i, j, v, candidate, actual)", failure)


def selected_success():
    # Chosen after a search to show the delayed merger, not a sample rate.
    x = 20003351393628606617148161844971137131176120350752062160642292091201254374975664573497603723211786708457813749623807
    v, c = path(x, 384)
    pred, log = skip(x, 384, 5, 180, 8)
    assert len(log) == 1 and pred == (c[-1], v[-1]) and min(v[1:]) > x
    i, q, _, j, a, t = log[0]
    assert (i, j) == (9, 157) and (a, t) != (c[j], v[j])
    y, z = path(t, 180)
    at = next(k for k in range(181) if (y[k], a+z[k]) == (v[j+k], c[j+k]))
    assert all((y[k], a+z[k]) == (v[j+k], c[j+k]) for k in range(at, 181))
    print("selected 384-step success, start/cut/meeting", i, j, j+at)


def finite_cancel():
    cases = 0
    for K, s in product(range(4, 10), range(1, 4)):
        M = 1 << (K+s)
        units = {pow(3, u, M) for u in range(M//4)}
        assert units == {u for u in range(M) if u % 8 in (1, 3)}
        # Enumerate conditional terminal fibers, including the likelihood's
        # dependence on the first K counts.
        for z in range(1 << K):
            output = []
            counts = set()
            for j in range(1 << s):
                y, c = path(z+(j << K), K)
                output.append(y[-1] % (1 << s))
                counts.add(c[-1])
            assert len(counts) == 1
            assert sorted(output) == list(range(1 << s))
        for d in range(1, 1 << K):
            v = (d & -d).bit_length()-1
            if v > K-3:
                continue
            shifts = Counter((u*d) % M for u in units)
            assert len(set(shifts.values())) == 1
            classes = {j % (8 << v) for j in shifts}
            assert len(classes) == 2 and len(shifts) == M//(4 << v)
            cases += 1
    print("native cancellation shift classes", cases)


if __name__ == "__main__":
    assert __debug__
    finite_cancel()
    check_samples()
    selected_success()
