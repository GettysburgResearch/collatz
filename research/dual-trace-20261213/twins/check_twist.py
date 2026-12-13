"""Exact tests of the finite steps in TWIST and EXTRACTION over F3.
The asymptotic inequalities require much larger fields.
"""
from itertools import product
from collections import Counter


def require(x, *w):
    if not x:
        raise ArithmeticError(w)


def rank(rows):
    pivots = {}
    for a in rows:
        a = list(a)
        for i, x in enumerate(a):
            if x == 0:
                continue
            if i not in pivots:
                pivots[i] = [(u*x) % 3 for u in a]
                break
            a[:] = [(u-x*v) % 3 for u,v in zip(a,pivots[i])]
    return len(pivots)


def vectors(n):
    return product(range(3), repeat=n)


def profile(a):
    n = len(a)
    return [rank([a[k:k+n-i] for k in range(i+1)]) for i in range(n)]


def multiply(v, w):
    a = [0]*(len(v)+len(w)-1)
    for i,x in enumerate(v):
        for j,y in enumerate(w):
            a[i+j] = (a[i+j]+x*y) % 3
    return tuple(a)


def ranks():
    total = exact = 0
    for n in range(1, 9):
        for a in vectors(n):
            h = profile(a)
            r = next((i for i,v in enumerate(h) if v<i+1), n)
            require(h == [min(i+1,n-i,r) for i in range(n)], a,h,r)
            total += 1
            # TWIST (5) when D=6, l=1, a=1, s=2.
            if n == 6 and r > 2:
                for c in range(3):
                    test = (
                        multiply((c,1), v+(1,)) for v in vectors(4))
                    count = sum(sum(i*j for i,j in zip(u,a)) % 3 == 0
                                for u in test)
                    require(count == 3**3, a,c,count)
                    exact += 1
    print("PASS",total,"Hankel profiles and",exact,"restricted divisor counts")


def remainder(f,g):
    a = list(f)
    for i in range(len(a)-len(g),-1,-1):
        c = a[i+len(g)-1]
        for j,x in enumerate(g):
            a[i+j] = (a[i+j]-c*x) % 3
    return tuple(a[:len(g)-1])


def irreducible(f,div):
    return all(any(remainder(f,g)) for g in div)


def plus(a,b):
    return tuple((i+j) % 3 for i,j in zip(a,b))


def neg(a):
    return tuple(-i % 3 for i in a)


def pair(a,b):
    return remainder(multiply(a,b),(1,0,1))


def phase(a,b):
    return sum(i*j for i,j in zip(a,b)) % 3


def extraction():
    n,m = 7,2
    div = [v+(1,) for l in range(1,n//2+1) for v in vectors(l)]
    primes = {v for v in vectors(n) if irreducible(v+(1,),div)}
    require(len(primes)==(3**7-3)//7)
    # Compare the two expansions of the second moment before normalizing.
    rows = {}
    for f in primes:
        rows.setdefault(f[m:],[]).append(pair(f[:m],f[n//2:n//2+m]))
    for lin in vectors(m):
        lhs,rhs = Counter(),Counter()
        for z in rows.values():
            for u in z:
                for v in z:
                    lhs[phase(lin,plus(u,neg(v)))] += 1
        for h in vectors(m):
            for f in primes:
                if plus(h,f[:m])+f[m:] in primes:
                    rhs[phase(lin,pair(h,f[n//2:n//2+m]))] += 1
        require(lhs==rhs,lin,lhs,rhs)
    print("PASS all 9 second-moment identities on",len(primes),"prime polynomials")


if __name__=="__main__":
    ranks()
    extraction()
