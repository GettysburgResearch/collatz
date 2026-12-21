"""Check the proposed near-geometric P-completeness result.

Python 3.10+. No dependencies. Use python -B check_collatz_weighted_sums.py.
Add --deep for exhaustive arithmetic and orbit tests at two CA steps
and two longer cases. The final map is a length-dependent variant.
The exponent decoder receives only the target and the coefficient schedule.
"""
from argparse import ArgumentParser
from collections import Counter
from functools import lru_cache
from itertools import product

P = 162
S = (0, 6, 23, 39, 60, 91, 110, 120, 132)
# (source type, target type, source column minus target column).
# Source 8 feeds from the preceding time. All others are in the same cell.
EDGES = ((8, 0, 0), (8, 1, 1), (0, 2, 0), (1, 2, 0),
         (0, 3, 0), (3, 4, 0), (8, 4, 1), (4, 5, 0),
         (8, 6, -1), (5, 6, 0), (2, 7, 0), (6, 7, 0), (7, 8, 0))
ACTIVE = ((0, 1, 4, 5), (1, 3, 4, 5), (0, 2, 5, 7))
IDLE = ((1, 2, 5, 6), (0, 4, 5, 6), (2, 4, 5, 6))


def local(base, r):
    return 3**(r-4) * base + 256 * (3**(r-4) - 2**(r-4))


def finite_checks():
    for r in (4, 8, 9, 10, 16, 40, 101):
        for base, rows in ((125, ACTIVE), (250, IDLE)):
            for i, row in enumerate(rows):
                pos = row + tuple(range(8, r+4))
                assert all(a < b for a, b in zip(pos, pos[1:]))
                assert sum(3**(r-1-j) << p for j, p in enumerate(pos)) == local(base,r)+i*3**r
                assert (pos[2] == 4) == (base == 125 and i < 2)
    offsets = [(S[v]-S[u]) % P for u,v,_ in EDGES]
    assert len(set(offsets)) == len(EDGES) == 13
    hits = Counter()
    for a, s in enumerate(S):
        for (u,v,_), delta in zip(EDGES, offsets):
            j = (s+delta) % P
            hits[j] += 1
            if j in S:
                assert a == u and j == S[v]
    assert max(hits.values()) == 2
    print("Six local rows, 13 delays, all 117 pairs of type and delay passed.")
    for m in (0,1,2,3,55,2**125+7):
        for b,c in product((0,1),repeat=2):
            u = 256*m+151-b-c
            pos = []
            for j in range(8):
                if u & 1:
                    pos.append(j)
                    u = (3*u+1)//2
                else:
                    u //= 2
            assert tuple(pos) == ((0,1,2),(1,2,4),(0,6,7))[b+c]
            assert u == 27*m+16+b*c
    print("Eight ordinary steps checked for all four bit pairs and six lifts.")


def shape(t):
    assert t >= 1
    width = 2*t+1
    delays = tuple(sorted(P*((width if u == 8 else 0)-b)+S[v]-S[u]
                          for u,v,b in EDGES))
    assert delays[0] == 10 and len(set(delays)) == 13
    out = P*(t*width+t)+S[8]
    return delays, out+delays[-1]


def schedule(t,r):
    delays, g = shape(t)
    B, V, D = r+4, 3**r, delays[-1]
    M = V**D
    A = M*3**(r-3) + sum(V**(D+1-d) << (B*d-4) for d in delays)
    assert A % 2 == 1
    assert (A-3**(r-3)*M) % (1 << (10*B-4)) == 0
    return g, M, A


def slots(bits):
    """Input-only part. There is no CA evaluation here."""
    t = (len(bits)-1)//2
    assert len(bits) == 2*t+1 and all(b in (0,1) for b in bits)
    width = len(bits)
    delays,g = shape(t)
    occupied = {}
    for c,b in enumerate(bits):
        occupied[P*c+S[8]] = 2*(1-b)
    for h in range(1, t+1):
        for c in range(h,width-h):
            for a,s in enumerate(S):
                occupied[P*(h*width+c)+s] = int(a in (0,1,3,5,8))
    assert max(occupied) == g-delays[-1]
    return delays,g,occupied


def encode(bits,r):
    delays,g,occupied = slots(bits)
    V,B,D = 3**r,r+4,delays[-1]
    # Horner evaluation of the target, no carry-free digit assumption.
    C = 0
    live = local(125,r)
    idle = local(250,r)
    for j in range(g+D):
        k = sum(0 <= j-d < g for d in delays)
        if j < g:
            val = (live if j in occupied else idle) + V*(2*k+occupied.get(j,0))
        else:
            val = V*(2*k-(j == g))
        C = C*V+(val << (B*j))
    return C


def decode(C,r,g,M,A):
    """Actual least-set-bit subtraction. Does not assume legal row positions."""
    V,B = 3**r,r+4
    base = M*V**g//3
    special = A*V**(g-1)
    residual, prev = C, -1
    for j in range(g):
        for i in range(r):
            # Continue also for negative residuals to check the exact signed
            # remainder. A decision-only decoder could already reject there.
            if residual == 0:
                return False, residual
            a = (residual & -residual).bit_length()-1
            if a <= prev:
                return False, residual
            prev = a
            residual -= (special if i == 2 else base) << a
            base //= 3
        special //= V
    return residual == 0, residual


def rule110(bits):
    """Independent specification via the eight bits of 110."""
    row = list(bits)
    while len(row) > 1:
        row = [(110 >> (4*a+2*b+c)) & 1 for a,b,c in zip(row,row[1:],row[2:])]
    return row[0]


def check_slots(bits):
    """Evaluate all occupied and unused slots, without big-integer arithmetic."""
    delays,g,occupied = slots(bits)
    data = {}
    for j in range(g):
        s = sum(data.get(j-d,0) for d in delays) + occupied.get(j,0)
        assert 0 <= s <= 2
        data[j] = int((ACTIVE if j in occupied else IDLE)[s][2]==4)
    assert data[g-delays[-1]] == rule110(bits)
    for j in range(g,g+delays[-1]):
        assert sum(data.get(j-d,0) for d in delays) == (j == g)*rule110(bits)


@lru_cache(maxsize=None)
def clock(t):
    """Parameters of the map, independent of the input word."""
    delays, g = shape(t)
    r, B = t+8, t+12
    q, K = r*g, B*g
    for a in range(3*B,3*B+5):
        p = 3**(q+a)
        k = p.bit_length()
        if 7*(1<<k) <= 10*p and 20*p <= 19*(1<<k):
            break
    else:
        raise AssertionError("Failed to choose prefix")
    s = k-a
    assert s > K and (1 << a) > 16*k
    M = 3**(r*delays[-1])
    delta = 27*sum(3**(r*(delays[-1]-u)) << (B*u-4) for u in delays)
    d = (delta*pow(M,-1,1<<s)) % (1<<s)
    assert d > 0 and d % (1<<a) == 0 and M*d % (1<<s) == delta % (1<<s)
    return k+1,r,a,d,s,K,q,M


def launch(t, C):
    """Encode the target into an n-bit positive integer."""
    n,r,a,d,s,K,q,M = clock(t)
    E = sum(3**(a-1-i)*(d >> (a-i)) for i in range(a) if (i-a-2)%r == 0)
    z = (-C * pow(M*3**q,-1,1<<s)) % (1<<s)
    u = 1 + (((z+1-E)*pow(3**a,-1,1<<s)-1) % (1<<s))
    x = ((u+(1<<s))<<a)-1
    assert x.bit_length() == n
    return x


def first_drop(x):
    """Use only the integer input. Recover the schedule from its bit length."""
    n = x.bit_length()
    t = 1
    while clock(t)[0] < n:
        t += 1
    m,r,a,d,*_ = clock(t)
    if m != n:
        d = 0
    y, odd = x, 0
    for i in range(1,n+1):
        if y & 1:
            addition = 1+d if (odd-a-2)%r == 0 else 1
            y = (3*y+addition) >> 1
            odd += 1
        else:
            y >>= 1
        if y < x:
            return i
    return None


def check_arithmetic(bits,r):
    t = (len(bits)-1)//2
    g,M,A = schedule(t,r)
    C = encode(bits,r)
    answer,residual = decode(C,r,g,M,A)
    assert answer == bool(rule110(bits))
    assert residual == (0 if answer else -(M << ((r+4)*g)))
    x = launch(t,C)
    assert first_drop(x) == (x.bit_length()-1 if answer else None)
    return int(answer)


def main():
    if not __debug__:
        raise SystemExit("Run without -O.")
    ap = ArgumentParser()
    ap.add_argument("--deep",action="store_true")
    opt = ap.parse_args()
    finite_checks()
    for t in (1,2,3,4):
        for bits in product((0,1),repeat=2*t+1):
            check_slots(bits)
        print(f"All {2**(2*t+1)} initial words at t={t} passed the slot test.")
    for t in ((1,2) if opt.deep else (1,)):
        count = sum(check_arithmetic(bits,t+8) for bits in product((0,1),repeat=2*t+1))
        print(f"Full arithmetic and orbits at t={t}: {count} yes, {2**(2*t+1)-count} no.")
    if opt.deep:
        for bits in [(0,0,0,0,0,0,0),(0,0,0,0,0,0,1)]:
            print("Full arithmetic and orbit at t=3:", bits, check_arithmetic(bits,11))


if __name__ == "__main__":
    main()
