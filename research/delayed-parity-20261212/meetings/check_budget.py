"""Exact certificate for BUDGET. Run with Python 3, no external libraries.

The calendar bound and suffix encoding adapt ../poles/check_ceiling.py.
All upper sums use integers or Fractions. No external delay data are used.
"""

from array import array
from bisect import bisect_right, insort
from fractions import Fraction as F
from itertools import accumulate
from math import comb
from pathlib import Path

M = 3**7
K = 6*M
STOP = 600
RATE = 26
BINS = 128
PREC = 2**40
SCALE = 2**64
THREE = [3**i for i in range(STOP+1)]
SMALL = 2**20
CUTS = ((2**26, 12, 2711), (4374*2**53, 51, 460), (2**71, 57, 359))
SHORT = {0: 50, 2: 20, 5: 15, 8: 15}
LONG = {0: 40, 3: 13, 6: 13, 12: 13, 21: 11, 36: 10}


def require(b):
    if not b:
        raise ArithmeticError("failed bound")


def defects():
    path = Path(__file__).with_name("potential.txt")
    values = list(map(int, path.read_text().split()))
    require(len(values) == 486 and min(values) >= 0 and max(values) <= 64*1024)
    data = iter(values)
    lam = [next(data) if i % 3 else 0 for i in range(M//3)]
    table = [0]*M
    for r in range(M):
        if r % 3 == 0:
            continue
        v = F(3*64, 2**25)
        for g in range(1, 25):
            y = (r << g) % M
            if y % 3 == 1 and y % 9 != 1:
                v = max(v, F(3*lam[y//3], 1024 << g))
        a = 1 - F(lam[r % (M//3)], 1024) + v + F(1, 2**20)
        table[r] = max(0, -(-a*BINS//1))
    require(max(table) <= 16*BINS)
    return table


def harmonic(n, table, levels):
    """Superlevel harmonic chord estimates in units of 1/(60*M*M)."""
    rows = [[], []]
    inv = pow(2, -n-1, M)
    pos = {a: [] for a in levels}
    for r, a in enumerate(table):
        if a:
            pos[a].append(r*inv % M)
    residues = []
    for a in reversed(levels):
        for i in pos[a]:
            insort(residues, i)
        p = len(residues)
        z = sum(residues) + min(i*M-p*h for i, h in enumerate(residues))
        for e, shifts in enumerate(((3*M,), (4*M, 5*M))):
            # 60 is a multiple of 3*4, 4*5 and 5*6.
            v = sum((p*(b+M)-z)*(60*M*M//(b*(b+M))) for b in shifts)
            rows[e].append(v)
    for i, r in enumerate(rows):
        rows[i] = [b-a for a, b in zip([0]+r, r)][::-1]
        require(min(rows[i]) >= 0)
    return rows


def suffix(e, weights):
    """Lower integer encodings of V times 2**64, by reverse Horner."""
    D = max(weights)
    states = {SCALE*weights[0]*e: 1}
    for d in range(D+1):
        out = {}
        constant = SCALE*(weights.get(d, 0)+e*weights.get(d+1, 0))
        for t, count in states.items():
            for r in (2*t, 2*t//3):
                h = constant+r
                shift = max(0, h.bit_length()-12)
                h = (h >> shift) << shift
                out[h] = out.get(h, 0)+count
        states = out
    keys = sorted(states)
    counts = list(accumulate((states[k] for k in keys), initial=0))
    sums = list(accumulate((k*states[k] for k in keys), initial=0))
    require(counts[-1] == 1 << (D+1))
    return keys, counts, sums


def prefix(m, bound):
    """Only odd starts, keeping the lower barrier on every prefix."""
    if bound is None:
        return [0]+[comb(m-1, q-1) for q in range(1, m+1)]
    require(bound >= 1)
    f = [0, 1]
    for i in range(2, m+1):
        f = [0] + [
            f[q-1]+f[q]
            if (1 << i)*bound.denominator <= THREE[q]*bound.numerator
            else 0
            for q in range(1, i)
        ] + [1]
    return f


def positive(n, e, levels, weights, dist, D, bound):
    m = n-D
    f = prefix(m, bound)
    keys, counts, sums = dist
    num = 0
    y = (RATE*BINS) << m
    for a, w in zip(levels, weights):
        if not w:
            continue
        c = a*10000*SCALE
        total = 0
        for q in range(m, 0, -1):
            z = c*THREE[q]
            if z < keys[0]*y:
                break
            i = bisect_right(keys, z//y)
            total += f[q]*(z*counts[i]-y*sums[i])*THREE[m-q]
        num += total*w
    den = SCALE*BINS*THREE[m]*10000*2**(n+1)*60*M*M
    return -(-PREC*num//den)


def coarse(n, levels, amounts):
    """Only the necessary positivity test A > .26*.40*chi_n."""
    q = n
    b = total = 1
    v = 0
    for a in levels:
        while q > 1 and a*10000*THREE[q-1] > RATE*40*BINS*2**n:
            b = b*(q-1)//(n-q+1)
            total += b
            q -= 1
        v += amounts[a]*a*total
    return -(-PREC*47*v//(60*M*BINS*2**n))


def verify_high():
    table = defects()
    levels = sorted(set(table)-{0})
    print("Defect levels", len(levels), "maximum", F(max(levels), BINS))
    ds = {}
    for w in (SHORT, LONG):
        require(sum(w.values()) == 100 and min(w.values()) > 0 and w[0] >= 40)
        ds[max(w)] = [suffix(e, w) for e in range(2)]
    amounts = {a: table.count(a) for a in levels}
    later = sum(coarse(n, levels, amounts) for n in range(216, STOP))
    totals = {X: later for X, _, _ in CUTS}
    for n in range(CUTS[0][1], 216):
        weights = harmonic(n, table, levels)
        for e in range(2):
            cache = {}
            for X, first, _ in CUTS:
                if n < first:
                    continue
                D = max(SHORT if X == 2**26 else LONG)
                require(n > D)
                bound = None
                if n < first+16:
                    height = F((4+2*e)*M*2**(n+1), X)
                    bound = max(F(1), height*(1+F(1, 2**15)))
                if (D, bound) not in cache:
                    cache[D, bound] = positive(
                        n, e, levels, weights[e], ds[D][e], D, bound)
                totals[X] += cache[D, bound]
    ratio = F(9761, 10000)
    require((3/ratio)**50 < 2**81 and 3**100 < 2**159)
    tail = 16*ratio**STOP/(1-ratio)
    rate = F(RATE, 100)/(1-F(1, 2**15))
    require(2**99 > 3**60)
    mesh = F(9932, 10000)
    require(mesh**100 > F(1, 2))
    require(16*5*mesh**4096/(1-mesh) < F(1, 10**7))
    for X, first, target in CUTS:
        require(K << first <= X < K << (first+1))
        err = F(16*4096+300, X)+F(1, 10**7)
        denom = 3-rate*(4+F(3, X))
        upper = (F(totals[X], PREC)+tail+err)/denom
        print("X", X, "positive sum and log correction in billionths, up",
              -(-10**9*totals[X]//PREC), -(-10**9*upper//1))
        require(denom > 0 and upper < F(target, 10000))


def T(x):
    return 3*(x//2)+2 if x % 2 else x//2


def low():
    steps = array("H", [0])*SMALL
    odds = array("H", [0])*SMALL
    powers = [1]
    for x in range(2, SMALL):
        u, t, q = x, 0, 0
        while u >= x:
            q += u % 2
            t += 1
            u = T(u)
        t += steps[u]
        q += odds[u]
        steps[x], odds[x] = t, q
        while len(powers) <= q:
            powers.append(3*powers[-1])
        require((100000 << t) <= 125315*x*powers[q])
    term = value = F(1)
    for j in range(1, 8):
        term *= F(2257, 10000*j)
        value += term
    require(value > F(125315, 100000))
    print("Log correction through first arrival below 0.2257 for x <", SMALL)


def halves():
    tab = []
    for x in range(1024):
        u, q = x, 0
        for _ in range(10):
            q += u % 2
            u = T(u)
        tab.append((3**q, u))
    todo = [(0, 0, 1, 1)]
    covered = 0
    limit = 2**26
    while todo:
        r, u, a, h = todo.pop()
        if 2*a < h and 2*u*h <= SMALL*(h-2*a)+2*a*r:
            covered += limit//h
            continue
        if h == limit:
            covered += 1
            if r < SMALL:
                continue
            for _ in range(100):
                if 2*u <= r:
                    break
                c, v = tab[u % 1024]
                u = c*(u//1024)+v
            require(2*u <= r)
        else:
            todo.append((r, T(u), a*(1+2*(u % 2)), 2*h))
            todo.append((r+h, T(u+a), a*(3-2*(u % 2)), 2*h))
    require(covered == limit)
    require(F(2711+2257, 10000)+F(2*1026, 3*SMALL) < F(498, 1000))
    print("Half descent through", limit-1, "total log correction < 0.498")


if __name__ == "__main__":
    verify_high()
    low()
    halves()
