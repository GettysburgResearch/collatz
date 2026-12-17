"""Dyadic moment certificate on the intervals in INTERVAL.md.

Use Python 3.10+ and g++ as for check_six.py. All comparisons in this
script are integer comparisons. The mask calculator from SIX is reused.
"""
from bisect import bisect_right
from math import comb
from fractions import Fraction as F
import check_six as six

S = six.ONE
U = six.UNIT
A = 10**10
P = 3000
BIG = 10**7
up = six.up

# 1000 times interval endpoints, moment, numerator and denominator of
# power envelope exponent, centesimal scale fraction in (9), heat cutoff.
CASES = [
    (331, None, 6, 6, 5, 46, 3072),
    (329, 331, 6, 6, 5, 46, 3072),
    (328, 329, 6, 6, 5, 46, 3072),
    (314, 328, 8, 4, 5, 46, 2048),
    (305, 314, 10, 3, 5, 43, 2048),
    (297, 305, 12, 3, 5, 43, 2048),
    (293, 297, 14, 2, 5, 43, 2048),
    (285, 293, 16, 2, 5, 43, 2048),
    (270, 285, 20, 2, 5, 40, 2048),
    (250, 270, 32, 2, 5, 37, 2048),
    (230, 250, 60, 1, 5, 34, 2048),
    (210, 230, 80, 1, 5, 31, 2048),
    (190, 210, 140, 1, 6, 29, 2048),
]


def root(num, den, e):
    """Smallest k >= 0 with den k^e >= num."""
    assert num >= 0 and den > 0 and e > 0
    lo, hi = -1, 1
    while hi**e * den < num:
        hi *= 2
    while hi-lo > 1:
        x = (lo+hi)//2
        if x**e * den >= num:
            hi = x
        else:
            lo = x
    return hi


def active(a):
    # Positive part of the difference of the two binomial laws.
    variation = sum(comb(12, i)*max(0, a**i*(P-a)**(12-i) -
                                    (P//3)**i*(P-P//3)**(12-i))
                    for i in range(13))
    return 366*S//1000 + up(S*variation, P**12)


def pure(a, b, rho, num, den, cut):
    # R and W through BIG, in units 1/S. Use SIX (9) and monotonicity.
    f = 3*(P-a)
    g = 2*P
    grid = [22]
    rs = [min(rho, up(35*S*f**22, 1000*g**22))]
    ws = [min(rho, up(75*S*f**21, 10000*g**21))]
    const = 100
    while grid[-1] < BIG:
        n = grid[-1]+max(1, grid[-1]//16)
        j = n-12
        r, w = rs[-1], ws[-1]
        const = max(const, root((100*max(r,w))**den*n**num, S**den, den))
        high = six.tail((630*(P//1000)-b)*j, P, j)
        for i, x, y in zip(grid, rs, ws):
            if i > j:
                break
            low = six.tail(5*a*j-631*(P//1000)*(5*i-4), 5*P, j)
            other = six.tail(630*(P//1000)*(j-i+3)-b*j, P, j)
            r = min(r, up(rho*x+(S-rho)*(low+high), S))
            w = min(w, up(rho*y+(S-rho)*other, S))
        grid.append(n)
        rs.append(r)
        ws.append(w)
    # Induction for all n >= BIG with i = ceil(cut*n/100).
    q = F(cut,100)
    assert (F(rho,S)/F(99,100))**den < q**num
    assert F(a,P)-F(631,1000)*(q+F(1,10000)) >= F(1,200)
    assert F(63,100)*(1-q-F(1,10000))-F(b,P) >= F(1,200)
    assert F(63,100)-F(b,P) >= F(1,200)
    assert F(BIG*cut,100)+1 < (BIG-12)*(q+F(1,10000))
    assert 200*BIG**2 <= 2**(BIG//21000)
    assert num <= 2*den
    return grid, rs, ws, const


def limits(m, a, d, end, rho, mesh):
    f = 3*(P-a)
    g = 2*P
    grid, rs, ws, _ = mesh
    # Bounds for the d/6 powers of the old amplitudes in units 1/A.
    def by_fibre(v):
        return root(A**6 * v*f**72*rho**(d-6),
                    U*g**72*S**(d-6), 6)

    def by_pure(x):
        return root(A**6*x**(d-1), S**(d-1), 6)

    left = [by_fibre(m["left"][h]) for h in range(22)]
    right = [0]+[by_fibre(m["right"][r]) for r in range(1,9)]
    delta = 63*S//100
    c, e = [], [0]
    for h in range(end+1):
        x = left[min(21,h)]
        if h >= 12:
            u = (up(m["trit"][h]*S*f**h, U*g**h) if h < 22 else
                 ws[bisect_right(grid, h)-1])
            x = min(x, by_pure(u+delta))
        c.append(x)
        delta = up((3*P-2*a)*delta, 3*P)
        if not h:
            continue
        y = right[min(8,h)]
        if h >= 10:
            v = (up(m["real"][h]*S*f**h, U*g**h) if h < 22 else
                 rs[bisect_right(grid, h)-1])
            y = min(y, by_pure(v))
        t = 3*h//2
        if t >= 22:
            y = min(y, by_pure(rs[bisect_right(grid, t)-1]+six.exp_minus(2*t,9)))
        e.append(y)
    return c, e


def energy_tail(n, num, den, d, const):
    # Integral of ((const+1)/100 x^(-num/den))^((d-1)/3) on [n,infty).
    u, v = num*(d-1), 3*den
    assert u > v
    return F(root((S*n*v)**v*(const+1)**(den*(d-1)),
                  (u-v)**v*100**(den*(d-1))*n**u, v), S)


def check(m, start, stop, d, num, den, cut, end):
    a, b = 3*start, (P//3 if stop is None else 3*stop)
    assert 190*3 <= a < b <= P//3 and d >= 6 and d%2 == 0
    # Binary entropy condition at the right endpoint, after exponentiation.
    assert (P**P)**d > (b**b*(P-b)**(P-b))**d * 3**(2*b*(d-1))
    rho = active(a)
    assert rho < S
    mesh = pure(a,b,rho,num,den,cut)
    const = mesh[-1]
    c, e = limits(m, a, d, end, rho, mesh)
    row = []
    mass = floors = 0
    t = 3
    for h in range(end+1):
        row = [c[h]]+[up(P*x+(b if y>x else a)*(y-x), P)
                     for x,y in zip(row[1:],row)]
        if h == t.bit_length():
            floors += e[len(row)]**6
            row.append(e[len(row)])
            t *= 3
        if h < end:
            mass += sum(x**6 for x in row)
    last = len(row)-1
    # For h>end the real perturbation is at most h^-2 /100.
    assert 63*end**2*(3*P-2*a)**end < (3*P)**end
    assert (3*P-2*a)*(end+1)**2 < 3*P*end**2
    small = F(mass+floors, A**6)
    future = energy_tail(last,num,den,d,const)
    z = F(sum(x*x for x in row), A**2) + future + energy_tail(end,num,den,d,const)
    cost = small+z**3*F(P**2,3*a*(P-a))+future**3
    print("Endpoint in thousandths, power, envelope in hundredths, cost in millionths",
          start, d, const, up(cost.numerator*10**6, cost.denominator), flush=True)
    assert cost < 1


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Assertions must be enabled")
    six.elementary_checks()
    masks = six.masks()
    assert masks['active'][12]*1000 < 366*U
    for case in CASES:
        check(masks, *case)
