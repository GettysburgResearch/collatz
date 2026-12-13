"""Small exact finite identities for DIGITAL.md and TRIANGLE.md, over F_3."""
from collections import Counter
from itertools import product
from check_rows import powers, addr, dot, primes, check, key


def trit_test():
    count = 0
    for a in range(1, 12):
        m = 2**a
        L = 3
        while L <= m:
            L *= 3
        P = 9*L
        inv = pow(m, -1, P)
        for c in range(m):
            z = 1 if (2*m+c+1) % 3 else 2
            changes = []
            for t in (L, 3*L):
                x = (t-z-c)*inv % P
                check(x % 3 != 2 and x+1 < P)
                q, u = divmod(m*x+c, P)
                r, v = divmod(m*(x+1)+c, P)
                check(q == r and (u,v) == (t-z,t+m-z))
                changes.append((u % L, v % L, (v//L - u//L) % 3,
                                (v//(3*L)-u//(3*L)) % 3))
                count += 1
            check(changes[0][:-1] == changes[1][:-1])
            check((changes[0][-1], changes[1][-1]) == (0, 1))
    print("adjacent input pairs", count)


def minus(x, y):
    return tuple((a-b) % 3 for a,b in zip(x, y, strict=True))


def conjugate(z):
    a,b = z
    return a-b,-b


def mult(z,w):
    a,b = z
    c,d = w
    return a*c-b*d, a*d+b*c-b*d


def add(z,w):
    return z[0]+w[0], z[1]+w[1]


def ft(U, chi):
    hist = Counter(dot(x, chi, 3) for x in U)
    return hist[0]-hist[1], hist[2]-hist[1]


def triangle(n,m):
    # In Z[omega], omega^2+omega+1=0, compare cubic Fourier
    # inversion on every high row with all prescribed low targets.
    V = powers(3,m)
    W = powers(3,n-m)
    irr = primes(3,n)
    S = {H: {x for x in V if x+H+(1,) in irr} for H in W}
    F = {(H,c):ft(S[H],c) for H in W for c in V}
    Ph = {(h,c):conjugate(ft([h],c)) for h in V for c in V}
    checks = totals = equal = 0
    for A,B in product(W,repeat=2):
        C = minus(minus((0,)*(n-m),A),B)
        T = {c:mult(mult(F[A,c], F[B,c]), F[C,c]) for c in V}
        for h in V:
            count = 0
            for x, y in product(S[A], S[B]):
                z = minus(minus(h,x),y)
                if z not in S[C]:
                    continue
                count += 1
                if not any(h):
                    xs = [addr(w,3) for w in [x+A,y+B,z+C]]
                    check(all((sum((u-1)//3**i % 3 for u in xs)) % 3 == 0
                              for i in range(n)))
                    equal += len({key(u,14)[1] for u in xs}) == 1
            out = (0,0)
            for c in V:
                out = add(out,mult(T[c],Ph[h,c]))
            check(out == (len(V)*count,0))
            checks += 1
            if not any(h):
                totals += count
    print("degree",n,"row identities",checks,"prime APs",totals,
          "same state at 14",equal)


if __name__ == "__main__":
    trit_test()
    triangle(5,2)
    triangle(6,3)
    triangle(7,3)
