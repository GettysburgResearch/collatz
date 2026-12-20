"""Integer enclosures for the early part of the transition window.

No floating-point values enter a decision. Reals have scale S,
with lo() and hi() rounding outward. See NORMAL.md for the integrals.
"""
from fractions import Fraction
from math import isqrt

S = 9 * 10**6 * 2**22
MU0, MU1 = 20750 * S // 100000, 20755 * S // 100000
BASE = 472 * S // 1000
ROOT2 = isqrt(2 * S * S)
G = 16384  # argument mesh for the normal law
Z = 128  # number of equal z cells
R = 384  # reciprocal of interval width in w
END = 4


def ceildiv(n, d):
    return -(-n // d)


def lo(x, y):
    return x * y // S


def hi(x, y):
    return ceildiv(x * y, S)


def sqrt0(x):
    return isqrt(x * S)


def atancut(k):
    return sum(Fraction((-1)**j, k**(2*j+1) * (2*j+1)) for j in range(16))


def constants():
    # The arctangent series and Machin addition formula.
    p = 16 * atancut(5) - 4 * atancut(239)
    lower, upper = Fraction(31415926, 10**7), Fraction(31415927, 10**7)
    assert lower < p - Fraction(4, 239**33)
    assert upper > p + Fraction(16, 5**33)
    assert 2**15849 < 3**10000 < 2**15850
    assert MU0 == Fraction(20750, 100000)*S and MU1 == Fraction(20755, 100000)*S
    assert S % (G * 16) == S % R == S % (3 * Z) == S % 120 == 0
    assert 100*(S - MU0) < 382 * MU0
    return lower, upper


def normal():
    """Enclose phi and Q=1-Phi on the grid. Extend from nodes by monotonicity."""
    lower, upper = constants()
    f = isqrt(S*S*upper.denominator // (2*upper.numerator))
    F = isqrt(S*S*lower.denominator // (2*lower.numerator)) + 1
    q = Q = S//2
    table = [(f, F, q, Q)]
    m = 2*G*G
    for i in range(7*G):
        # exp(-a/m) in [1-a/m,1-a/m+(a/m)^2/2].
        a = 2*i+1
        old = F
        f = f * (m-a) // m
        F = ceildiv(F * (2*m*(m-a)+a*a), 2*m*m)
        q = max(0, q-ceildiv(old, G))
        Q -= f//G
        table.append((f,F,q,Q))
    return table


def grid0(x):
    return x // (S//G)


def grid1(x):
    return ceildiv(x, S//G)


def erf0(x):
    return S - 2 * TABLE[grid0(lo(ROOT2,x))][3]


def erf1(x):
    return S - 2 * TABLE[grid1(hi(ROOT2+1,x))][2]


def asin1(x):
    """Upper bound on arcsin(x) by 40 positive terms plus geometric tail."""
    y = hi(x,x)
    assert y < S
    t = x
    out = 0
    for k in range(40):
        out += t
        t = ceildiv(hi(t,y) * (2*k+1)**2, (2*k+2)*(2*k+3))
    return out + ceildiv(t*S, S-y)


def asin0(x):
    y = lo(x,x)
    t = x
    out = 0
    for k in range(40):
        out += t
        t = lo(t,y) * (2*k+1)**2 // ((2*k+2)*(2*k+3))
    return out


def baseline():
    """Polar formula for the original raw normalized sensitivity."""
    parts = 2048
    total = cross = 0
    assert S % (3*parts) == 0
    for j in range(parts):
        z = S//3 + j*(S//(3*parts))
        Z1 = z + S//(3*parts)
        r, R1 = lo(MU0,z), hi(MU1,Z1)
        v, V = lo(S-MU1,z), hi(S-MU0,Z1)
        b = sqrt0(v*S//(S-r))
        B = sqrt0(ceildiv(V*S,S-R1)) + 1
        d, D = sqrt0(v//2), sqrt0(ceildiv(V,2)) + 1
        # asin(b)+b sqrt(1-b^2) increases on [0,1].
        total += hi(S-r,asin1(B)+hi(B,sqrt0(S-lo(B,B))+1))
        total += hi(R1,asin1(D)) - lo(d,sqrt0(S-hi(D,D)))
        # The second expression is pi K. Keep each sign explicit.
        gap = asin0(b) - asin1(D)
        assert gap > 0
        cross += lo(r,gap) + lo(d,sqrt0(S-hi(D,D)))
        cross -= hi(ceildiv(S-r,2),hi(B,sqrt0(S-lo(b,b))+1))
    assert cross > 0
    avg_lower = cross*10**7//(31415927*parts)
    assert avg_lower > 6*S//100
    avg_upper = ceildiv(2*total*10**7,31415926*parts)
    assert avg_upper < BASE, (avg_upper,BASE)
    return avg_upper,avg_lower


def put0(x,s):
    # C(x,s)=s phi(x/s)-x Q(x/s).
    u = x*G//s
    return lo(s,TABLE[ceildiv(x*G,s)][0]) - hi(x,TABLE[u][3])


def put1(x,s):
    u = x*G//s
    return hi(s,TABLE[u][1]) - lo(x,TABLE[ceildiv(x*G,s)][2])


def coefficients(i):
    z = S//3 + i*(S//(3*Z))
    Z1 = z + S//(3*Z)
    r, R1 = lo(MU0,z), hi(MU1,Z1)
    v, V = lo(S-MU1,z), hi(S-MU0,Z1)
    s, s1 = sqrt0(S-hi(R1,R1)), sqrt0(S-lo(r,r))+1
    c = sqrt0(v*S // (4*hi(S-r,S-z)))
    c1 = sqrt0(ceildiv(V*S,4*lo(S-R1,S-Z1)))+1
    a = sqrt0(v*S // (2*(2*S-v)))
    a1 = sqrt0(ceildiv(V*S,2*(2*S-V)))+1
    b = sqrt0((S-Z1)*S // hi(S+R1,2*S-v))
    return r,R1,s,s1,c,c1,a,a1,b


def bound(w,W,cell):
    """Return P- and M+ using the same lower replacement of P."""
    r,r1,s,s1,c,c1,a,a1,b = cell
    x = hi(S-r,W)
    width = 7*S//5
    cap = max(0, put0(x,s)-put1(x+width,s))
    p = erf0(lo(a,w)) + 2*cap*erf0(lo(c,width))//width
    # P' >= 2 sqrt(2) alpha phi(sqrt(2) alpha w) erf(beta w).
    u = grid1(hi(ROOT2+1,hi(a1,W)))
    slope = lo(lo(lo(2*ROOT2,a),TABLE[u][0]),erf0(lo(b,w)))
    y = lo(r,w)
    B = put1(y,s1)
    Q = TABLE[y*G//s1][3]
    assert B > 0
    J = hi(B,erf1(hi(c1,x+ceildiv(hi(s1,s1)*Q,B))))
    m = hi(hi(r1,W),p) - lo(S+r,slope) + J
    return p,m


def cells():
    zcells = [coefficients(i) for i in range(Z)]
    out = []
    for j in range(2*R//3,END*R):
        w,W = j*(S//R),(j+1)*(S//R)
        p=m=0
        for zcell in zcells:
            dp,dm = bound(w,W,zcell)
            p += dp
            m += dm
        assert p//Z >= BASE or m >= 0
        out.append((w,W,p//Z-BASE,ceildiv(m,Z)))
    return out


def audit(data):
    # From w=4 on the simple one-sided bound suffices.
    a = coefficients(0)[6]
    assert TABLE[0][1] < 2*S//5
    tail = lo(S-MU1,erf0(END*a)) - BASE - (4*S//5)//END
    assert tail > S//50, tail
    # Check the sharper pointwise inequality with D=min(w,4(w-2)).
    assert all(A>0 for w,W,A,M in data if w>=2*S)
    margin = min(lo(A,2*w-min(W,4*(W-2*S)))-2*M
                 for w,W,A,M in data if w>=2*S)
    assert margin > S//5, margin
    for speed, start in [(382,144),(100,80)]:
        worst = -S
        for i in range(start,240):
            L,H = i*(S//120),(i+1)*(S//120)
            total = 0
            for w,W,A,M in data:
                if W <= L:
                    continue
                small = lo(1599*S//1600,max(0,w-H))
                large = min(W,ceildiv(speed*(W-L),100))
                def value(d):
                    return hi(d,2*M-lo(A,2*(w if A>=0 else W)-d))
                v = max(value(small),value(large))
                f = TABLE[grid0(w)][1] if v>0 else TABLE[grid1(W)][0]
                total += hi(v,f)
            worst = max(worst,ceildiv(total,R))
        print("speed",speed,"upper integral",worst,"/",S)
        assert worst < -S//2000, (speed,worst)
    print("pointwise margin",margin,"/",S,"tail",tail,"/",S)


if __name__ == "__main__":
    TABLE = normal()
    print("I upper, K lower",baseline(),"/",S)
    audit(cells())
