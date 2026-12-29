"""Exact clock cover for returns to +1 and -1.

Run after checking the table exported by ../grid/slots.cpp.
Python 3.10+, standard library. See Clocks.md for the proof.
"""
from bisect import bisect_right
from fractions import Fraction as F
from mmap import mmap, ACCESS_READ
import sys

if not __debug__:
    raise RuntimeError('assertions must be enabled')

DEPTH = 32
LIMIT = 10**26
EDGE = [(20 + i % 20) * 2**(i // 20) for i in range(201)]


def hit(table, i, j, x, y):
    idx = ((180*i+j)*243 + y % 243)*8 + (x % 64)//8
    return table[idx] >> (x % 8) & 1


# Prefix records have endpoint s and counts a,b. Each record from this
# generator has legal parity, regardless of the sign of the initial state.
def greedy(e, depth):
    s, a, b = e, 0, 0
    for _ in range(depth+1):
        yield s, a, b
        k = s % 2 + 2
        s, a, b = (3**k*(2*s+1)-1)//4, a+k, b+1


def extensions(s, a, b, depth):
    yield s, a, b
    if depth:
        for k in (s % 2, s % 2+2):
            z = (3**k*(2*s+1)-1)//4
            yield from extensions(z, a+k, b+1, depth-1)


def prefixes(e):
    # Candidate selection affects efficiency only. Every candidate is
    # an actual prefix. Retain one copy per endpoint and clock pair.
    seen = set()
    for s, a, b in greedy(e, DEPTH):
        for z, i, j in extensions(s, a, b, 6):
            if (z,i,j) not in seen:
                seen.add((z,i,j))
                yield z, 3**i, 2**j, i, j


def sufficient(e):
    s, a, b = list(greedy(e, DEPTH))[-1]
    return 2*e / ((2*s+1+F(1,7)) * F(2**b,3**a))


def necessary(e, a):
    depth = min(DEPTH, (a-1)//3)
    s, i, j = list(greedy(e, depth))[-1]
    return 2*e / (F((2*s+1)*2**j, 3**i) - F(2**j,3**a))


def uf(e, slope):
    return 2*e/slope - (2*e+1)


def advance(table, e, u, choices, max_a, max_b):
    """Find a right-open neighborhood of u covered by one exact cell."""
    n, d = u.numerator, u.denominator
    best, budget = u, None
    for s, p, q, a, b in choices:
        if a > max_a or b > max_b:
            continue
        # num/den = R * P where R=2/Q, P=p/q is the prefix slope.
        num, den = e*(n+(2*e+1)*d)*p, d*q
        assert num > 0
        c = e*num - (2*s+1)*den
        if c <= 0:
            continue
        i = bisect_right(EDGE,c*640//den)-1
        if not 0 <= i < 200:
            continue
        # Add t terminal divisions. Skip a run of very small candidates.
        first = max(0, num.bit_length()-c.bit_length()-5)
        for t in range(first, min(max_b-b+1,256)):
            z = 1 << t
            j = bisect_right(EDGE,z*c*320//num)-1
            if j < 0:
                continue
            if j >= 180:
                break
            if not hit(table,i,j,s,e*z):
                continue
            assert EDGE[i]*den <= 640*c < EDGE[i+1]*den
            assert EDGE[j]*num <= 320*z*c < EDGE[j+1]*num
            # Both cell coordinates are strictly increasing in u.
            upper = F(q*(EDGE[i+1]+640*(2*s+1)), p*640) - (2*e+1)
            if 320*z > e*EDGE[j+1]:
                cap = F(q*(2*s+1)*320*z, p*(320*z-e*EDGE[j+1]))
                upper = min(upper, cap-(2*e+1))
            assert upper > u
            if upper > best:
                best, budget = upper, (a,b+t)
            if best-u > F(1,40):
                return best, budget
    assert best > u, ('uncovered',e,u,max_a,max_b)
    return best, budget


def cover(table, e, threshold):
    choices = list(prefixes(e))
    step = F(3,4) if e == 1 else F(3,2)
    u, end = uf(e,threshold), uf(e,threshold*step)
    size = mx_a = mx_b = 0
    while u <= end:
        u, (a,b) = advance(table,e,u,choices,1000,1000)
        mx_a, mx_b = max(mx_a,a), max(mx_b,b)
        size += 1
    print('Intervals, maximum prefix U, maximum removed D:',size,mx_a,mx_b)

    # The smallest clock pair in each defect class lies in this band.
    # If its defect is large then its two clocks already fit every
    # witness. For a small defect, check that specific pair directly.
    for f in range(0 if e == 1 else 3, max(mx_a,mx_b)):
        a = f
        b = 2*a-f if e == 1 else a+f
        slope = F(3**a,2**b)
        while e*(slope-threshold) > 0:
            a += 1
            b += 2 if e == 1 else 1
            slope *= step
        assert slope == F(3**a,2**b)
        advance(table,e,uf(e,slope),choices,a,b)


# Fixed-point, outward-rounded log enclosure by the atanh expansion.
SCALE = 2**248


def ln(z):
    z = F(z)
    w = (z-1)/(z+1)
    assert abs(w) <= F(1,2)
    x, y = w.numerator, w.denominator
    lo = sum((2*SCALE*x**j)//(j*y**j) for j in range(1,301,2))
    return lo-1, lo+151


def log2_bounds(z):
    s, t = ln(2)
    assert 0 < s <= t
    a, b = ln(z)
    low = min(F(a,s),F(a,t))*SCALE
    high = max(F(b,s),F(b,t))*SCALE
    return low//1, -((-high)//1)


def floors(n,p,q):
    """Sum floor((p*i+q)/SCALE) over i=0,...,n-1."""
    m, answer = SCALE, 0
    while True:
        a,p = divmod(p,m)
        b,q = divmod(q,m)
        answer += a*n*(n-1)//2 + b*n
        n,q = divmod(p*n+q,m)
        if not n:
            return answer
        m,p = p,m


def lattice(e, threshold):
    for a in range(1,3*DEPTH+1):
        outer = necessary(e,a)
        for b in range(a,2*a+1):
            q = F(3**a,2**b)
            if e*(q-threshold)>0 and e*(q-outer)<=0:
                assert (a,b) == ((1,2) if e == 1 else (1,1))

    outer = necessary(e,3*DEPTH+1)
    assert 0 < e*(outer-threshold) < F(1,10**29)
    l, h = sorted((threshold,outer))
    u, v = log2_bounds(3)
    ll, _ = log2_bounds(l)
    _, hh = log2_bounds(h)
    assert ll <= hh
    # Include both endpoints. a=i+1 in both calls to floors.
    total = LIMIT + floors(LIMIT,v,v-ll) + floors(LIMIT,-u,hh-u)
    assert total == 0
    print('No clock pairs in the gap through',LIMIT,'multiplications.')


if __name__ == '__main__':
    with open(sys.argv[1],'rb') as source, mmap(source.fileno(),0,access=ACCESS_READ) as data:
        assert len(data) == 200*180*243*8
        for sign in (1,-1):
            q0 = sufficient(sign)
            print('Sign and sufficient slope:',sign,q0,flush=True)
            cover(data,sign,q0)
            lattice(sign,q0)
