"""Integer cell verification for Sixteen.md. Python 3.9+, standard library."""
from fractions import Fraction as Q
from itertools import product

from check import ln, ratio, upper_cross


P = (612, 626, 627, 629)
DEN = 1000**8
GRID = 1 << 27
COST = Q(".00018")
CAP = Q("1.00274")
WEIGHTS = (1, 2, 2, 2, 2, 2, 2, 2, 1)


def rows():
    """Rows of PP*, folded around zero. Denominator DEN."""
    mu = [0]*16
    for bits in product(range(2), repeat=4):
        s = j = 0
        w = 1
        for t, (p, bit) in enumerate(zip(P, bits)):
            if bit:
                j += 1
                s += (1 << t)*pow(3, -j, 16)
            w *= p if bit else 1000-p
        mu[s % 16] += w
    assert sum(mu) == 1000**4
    c = [sum(mu[j]*mu[j-i] for j in range(16)) for i in range(16)]
    assert sum(c) == DEN and min(c)*10 > 7*max(c)
    assert 16*c[0] < 2*DEN
    d = [[0]*9 for _ in range(9)]
    for t in range(9):
        for j in range(16):
            d[t][min(j, 16-j)] += c[t-j]
    return d


def verify(d):
    """Cover every normalized Euler point by integer interval splitting."""
    k0 = CAP.denominator * 16**10
    k1 = CAP.numerator * (GRID*DEN)**11
    r0 = d[0]
    rows_scaled = [[GRID*x for x in row] for row in d]
    seen = cut = done = 0
    stack = [([GRID] + [7*GRID//10]*8, [GRID]*9)]
    while stack:
        lo, hi = stack.pop()
        seen += 1
        l = [x**21 for x in lo]
        u = [x**21 for x in hi]
        small = sum(x*y for x, y in zip(r0, l))
        large = sum(x*y for x, y in zip(r0, u))
        empty = False
        for _ in range(20):
            before = sum(hi) - sum(lo)
            for t in range(1, 9):
                r = (lo[t]+hi[t])//2
                a = b = 0
                for x, y, v, w in zip(rows_scaled[t], r0, l, u):
                    coef = x - r*y
                    if coef >= 0:
                        a += coef*v
                        b += coef*w
                    else:
                        a += coef*w
                        b += coef*v
                low = r + a//(large if a >= 0 else small)
                high = r - (-b)//(small if b >= 0 else large)
                if low > hi[t] or high < lo[t]:
                    empty = True
                    break
                if low > lo[t]:
                    lo[t] = low
                    v = low**21
                    small += r0[t]*(v-l[t])
                    l[t] = v
                if high < hi[t]:
                    hi[t] = high
                    w = high**21
                    large += r0[t]*(w-u[t])
                    u[t] = w
            if empty or 5*(sum(hi)-sum(lo)) >= 4*before:
                break
        if empty:
            cut += 1
            continue
        # large / (DEN*GRID**21) bounds L_0 above.
        # moment / (16*GRID**22) bounds S below.
        moment = sum(w*x*y for w, x, y in zip(WEIGHTS, l, lo))
        if k0*large**11 < k1*moment**10:
            done += 1
            continue
        j = max(range(1, 9), key=lambda i: hi[i]-lo[i])
        assert hi[j]-lo[j] >= 2, (lo, hi)
        mid = (lo[j]+hi[j])//2
        top, bottom = lo.copy(), hi.copy()
        top[j] = bottom[j] = mid
        stack.extend([(top, hi), (lo, bottom)])
    assert seen == 2*(cut+done)-1
    print("boxes", seen, "excluded", cut, "certified leaves", done)


def parameters():
    eps = Q(".0000001")
    rho = Q(11, 6)
    ps = [Q(p, 1000) for p in P]
    d = sum(ratio(p/(1-p), 3)[0] for p in ps)/4
    cross = (sum(upper_cross(p, 0) for p in ps) + COST)/4
    assert d*(1-rho/180) > Q(5, 11)
    assert 1 + 22*COST*ln(2)[0] > CAP
    g = rho*(1-cross) - 2*eps
    assert g > Q(".09110")
    print("slope", float(d), "cross", float(cross), "saving", float(g))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to enforce all checks.")
    parameters()
    verify(rows())
