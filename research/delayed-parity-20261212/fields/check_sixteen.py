"""Exact lower certificate for the mod-16 score.
Only integer and rational arithmetic. Keep checks active also with -O.
"""
from bisect import bisect_right
from fractions import Fraction as F


STEPS = 256
SCALE = 10**8
MESH = 12288
HORIZON = 10
POWER3 = [3**q for q in range(STEPS+1)]
SCORE = (0, 32, -100, 45, 10, 20, -51, 44)
BANDS = ((53, 80), (65, 77), (77, 74), (87, 71), (100, 0))


def check(value):
    if not value:
        raise AssertionError()


def surviving(r):
    """Counts at each grade when each partial score 2^S is >= r."""
    a = [1]
    m = 0
    for t in range(1, STEPS+1):
        if POWER3[m+1]*r.numerator <= r.denominator << t:
            m += 1
        b = a+[0]
        a = [1]+[b[q]+b[q-1] for q in range(1, m+1)]
    return a


def prep():
    a = surviving(F(1))
    check(sum(a)*10 < 3*2**STEPS)
    check(2*sum(POWER3[q]*v for q, v in enumerate(a))*2000000 < 4**STEPS)
    thresholds = sorted(F(2**t, POWER3[q]) for t in range(1, STEPS+1)
                        for q in range(t+1) if POWER3[q] < 2**t <= 2*POWER3[q])
    return thresholds, [sum(surviving(r)) for r in thresholds]


def step(values, w, l):
    """One Bellman update. w is scaled by SCALE and l by 100*SCALE."""
    a, b, c, d, e, f, g, h = values
    u, v, z, t = min(a, e), min(b, f), min(c, g), min(d, h)
    j, k = min(u, z), min(v, t)
    m = min(j, k)
    return (j+l, 32*w+z, -100*w+3*l+m, 45*w+v,
            10*w+l+k, 20*w+u, -51*w+2*l+m, 44*w+t)


def small():
    check(sum(SCORE) == 0 and SCORE[0] == 0)
    for start in range(1, 1025):
        v = start
        for _ in range(1000):
            if v == 1:
                break
            v = (3*v+1)//2 if v % 2 else v//2
        check(v == 1)
    check(3073**500 < 2**793 * 1024**500)
    check(3**2 > 2**3)
    # Verify each possible minimizing successor in the explicit update.
    for which in range(8):
        raw = [0 if i == which else 19 for i in range(8)]
        expected = []
        for i in range(8):
            t = 3*(2*i+1)+1
            a = min(4, (t & -t).bit_length()-1)
            allowed = [j for j in range(8) if (2**a*(2*j+1)-t) % 16 == 0]
            expected.append(SCORE[i]*3+7*(a-1)+min(raw[j] for j in allowed))
        check(tuple(expected) == step(raw, 3, 7))


def certify():
    thresholds, survivors = prep()
    bands = [(SCALE*z//100, l) for z, l in BANDS]
    total = 0
    for i in range(MESH):
        r = F(2*MESH+2*i+1, 2*MESH)
        t = r
        weights = []
        cuts = {0}
        for _ in range(HORIZON):
            a, b = t.numerator, t.denominator
            cutoff = SCALE*b//a
            cuts.add(cutoff)
            paths = survivors[bisect_right(thresholds, t)]
            w = paths*a*SCALE//(b << (STEPS+1))
            weights.append((cutoff, w))
            t = t*3/(2 if 3*t < 4 else 4)
        cuts.update(u for u, _ in bands)
        points = sorted(cuts)
        for low, hi in zip(points, points[1:]):
            l = next(v for u, v in bands if hi <= u)*(100*SCALE//1000)
            v = (0,)*8
            cutoff, w = weights[-1]
            wnext = step(v, w if hi <= cutoff else 0, l)
            for cutoff, w in weights[-2::-1]:
                masked = w if hi <= cutoff else 0
                v = step(v, masked, l)
                wnext = step(wnext, masked, l)
            gain = min(b-a for a, b in zip(v, wnext))-l*586//1000
            total += gain*(hi-low)*r.denominator//r.numerator
    lower = F(total, MESH*SCALE**2*100)
    check(lower > F(85, 100000))
    check(lower-F(12, 2*MESH)-F(1, 50000) > F(1, 3000))
    return total, lower


if __name__ == "__main__":
    small()
    print("Integer numerator and lower Riemann sum", *certify())
