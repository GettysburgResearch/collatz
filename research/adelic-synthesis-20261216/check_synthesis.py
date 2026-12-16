"""Exact small controls for the determinant, jet and binary arguments."""
from fractions import Fraction as F
from itertools import combinations, product, permutations
from math import gcd, prod
from random import Random


def require(x):
    if not x:
        raise AssertionError("finite control failed")


def det(a):
    if len(a) == 1:
        return a[0][0]
    return sum((-1)**j * e * det([r[:j] + r[j+1:] for r in a[1:]])
               for j, e in enumerate(a[0]))


def vp(x, p):
    y = F(x)
    require(y != 0)
    a, b, i = y.numerator, y.denominator, 0
    while a % p == 0:
        a //= p
        i += 1
    while b % p == 0:
        b //= p
        i -= 1
    return i


def check_arc(start, n=4):
    x = start
    t = [0]
    r = [F(0)]
    pairs = [(1, 0), (1, start)]
    for h in range(n):
        z = 3*x+1
        a = vp(z, 2)
        t.append(t[-1]+a)
        x = z >> a
        pairs.append((3**(h+1), x << t[-1]))
        r.append(F(pairs[-1][1], pairs[-1][0])-start)
    m = len(pairs)
    v = [[a**(m-1-k)*b**k for k in range(m)] for a, b in pairs]
    d = prod(a*y-b*c for (a,b),(c,y) in combinations(pairs, 2))
    require(d == det(v) and d > 0)
    # Exponentiated second inequality in ALL_PLACEMENTS (largest entry).
    require(d**2*3**(n*(n+1)) <= pairs[-1][1]**((n+1)*m))
    for i,j in combinations(range(n+1), 2):
        require((vp(r[j]-r[i], 2), vp(r[j]-r[i], 3)) == (t[i], -j))
    # Primitive interpolation nullvectors for every subset of size k+2.
    for h in range(3, n+2):
        for s in combinations(range(n+1), h):
            w = [F(1)/prod(r[i]-r[j] for j in s if j != i) for i in s]
            scale = prod(v.denominator for v in w)
            z = [int(v*scale) for v in w]
            g = gcd(*z)
            z = [v//g for v in z]
            for b in range(h-1):
                require(sum(c*r[i]**b for c,i in zip(z,s)) == 0)
            require(vp(z[-1],3) >= sum(s[-1]-i for i in s[1:-1]))
            require(vp(z[0],2) >= sum(t[i]-t[s[0]] for i in s[1:-1]))


def check_exact(g, k):
    # For 2 by 2 integer transforms construct the fixed triangular row of EXACT.
    # Row operations send the first column to (gcd,0) over Z, or the last
    # column to (0,gcd) for the opposite orientation.
    def triangle(a, rev):
        x,y = a[0][rev],a[1][rev]
        p,q,b,c = 1,0,0,1
        while y:
            t = x//y
            x,y = y,x-t*y
            p,b = b,p-t*b
            q,c = c,q-t*c
        u = [[p,q],[b,c]]
        if rev:
            u.reverse()
        if det(u) == -1:
            u[0] = [-z for z in u[0]]
        require(det(u) == 1)
        return [[sum(r[i]*a[i][j] for i in range(2)) for j in range(2)] for r in u]
    t = [triangle(a, int(i==1)) for i,a in enumerate(g)]
    l = 2*k
    words = sorted(set(permutations([0,1]*k)))
    # Contract over the common label on each date independently.
    atom = {w:sum(prod(a[i][j] for a,i in zip(t,w)) for j in range(2))
            for w in product(range(2),repeat=len(t))}
    for labels in product(words,repeat=len(t)):
        value = prod(atom[w] for w in zip(*labels))
        target = prod(det(a) for a in g)**k if len(set(labels)) == 1 else 0
        require(len(labels[0]) == l and value == target)


def check_period(u, bound):
    # Check only the circular group implication (1) => global period.
    n = len(u)
    dist = [sum(x != u[(i+h)%n] for i,x in enumerate(u)) for h in range(n)]
    loss = max(min(dist[(d*h)%n] for d in range(1,bound+1)) for h in range(n))
    def edits(d):
        return sum(min(sum(u[i::d]), n//d-sum(u[i::d])) for i in range(d))
    require(min(edits(d) for d in range(1,bound**2+1) if n%d == 0) <= 3*bound**2*loss)


if __name__ == '__main__':
    rng = Random(244)
    for x in range(1,256,2):
        check_arc(x)
    for _ in range(100):
        g = []
        while len(g)<3:
            a = [[rng.randint(-9,9) for _ in range(2)] for _ in range(2)]
            if det(a):
                g.append(a)
        check_exact(g,2)
    count = 0
    for n in range(1,11):
        for u in product((0,1),repeat=n):
            for k in (1,2,3):
                check_period(u,k)
                count += 1
    print(f"128 odd arcs, 100 integral diagonal restrictions, {count} circular controls passed")
