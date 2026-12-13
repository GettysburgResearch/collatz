"""Exact finite checks for LIFTS.md. Python 3 and SymPy."""
from fractions import Fraction
from itertools import combinations
from math import ceil, floor
from sympy import Matrix, Poly, Symbol, ZZ

X = Symbol("X")


def require(claim, *witness):
    if not claim:
        raise ArithmeticError(witness)


def alphabet(n, q):
    return [sum(2**i * 3**(q-j-1) for j,i in enumerate(t))
            for t in combinations(range(n), q)]


def interval(C, a, b, k):
    return range(ceil(Fraction(min(C)*k, b-a)),
                 floor(Fraction(max(C)*k, b-a))+1)


def characteristic(C,a,b,k):
    I = interval(C,a,b,k)
    w = (Poly.from_dict({(c,):1 for c in C},X,domain=ZZ)**k).as_dict()
    A = Matrix([[w.get((b*y-a*x,),0) for y in I] for x in I])
    return list(map(int,A.charpoly().all_coeffs()))


def polygon():
    polys = charges = 0
    for n,q in [(2,1),(3,1),(4,2),(5,2),(6,3)]:
        C,a,b = alphabet(n,q),3**q,2**n
        cache = {}
        for p,h in [(2,n),(3,q)]:
            caps = [len(interval(C,a,b,p**j)) for j in range(h)]
            for m in (1,2,3):
                for e in range(5):
                    k = m*p**e
                    if k > 32 or len(interval(C,a,b,k)) > 48:
                        break
                    if k not in cache:
                        cache[k] = characteristic(C,a,b,k)
                        polys += 1
                    now = cache[k]
                    if e:
                        prev = cache[k//p]
                        for i in range(max(len(prev),len(now))):
                            l = now[i] if i<len(now) else 0
                            r = prev[i] if i<len(prev) else 0
                            require((l-r)%p**e == 0,n,q,k,p,e,i)
                    if m == 1:
                        for i,coef in enumerate(now):
                            cost = sum(max(0,i-d) for d in caps)
                            require(coef%p**cost==0,n,q,k,p,i,cost)
                            charges += 1
    print("PASS",polys,"integer characteristic polynomials and",charges,"depth bounds")


def trace_count(n,q,d,p,prec):
    """Compute the cyclic trace for a large exponent by powering
    in (Z/p^prec)[X]/(X^D-1). Use a multiple of the unit exponent
    of every unramified residue ring needed up to order D."""
    a,b = 3**q,2**n
    D = b**d-a**d
    f = 1
    while pow(p,f,D) != 1%D:
        f += 1
    k = p**prec * (p**f - 1)
    modulus = p**prec
    def mult(x,y):
        v = [0]*D
        for i,u in enumerate(x):
            if u:
                for j,w in enumerate(y):
                    v[(i+j)%D] += u*w
        return [z%modulus for z in v]
    v = [1]+[0]*(D-1)
    for j in range(d):
        digit = [0]*D
        for c in alphabet(n,q):
            digit[c*b**j*a**(d-1-j)%D] += 1
        v = mult(v,digit)
    w = [1]+[0]*(D-1)
    while k:
        if k%2:
            w = mult(w,v)
        v = mult(v,v)
        k //= 2
    return w[0]


def avoidance():
    cases = 0
    # For X+X² the only eligible zero is 1 at p=2.
    # For X+X²+X⁴ it is 1 at p=3. In F₂ the remaining cubic
    # X³+X+1 has roots of order 7, forming one r-orbit
    # of order six for (a,b)=(3,8), invisible at d=1,2.
    for n,q,top in [(2,1,4),(3,1,2)]:
        for p in [2,3]:
            for d in range(1,top+1):
                D = (2**n)**d-(3**q)**d
                bad = int((n,p) in [(2,2),(3,3)])
                for prec in [1,2,4,7]:
                    value = trace_count(n,q,d,p,prec)
                    require((D*value-(D-bad))%p**prec==0,n,q,p,d,prec,value)
                    cases += 1
    print("PASS",cases,"complete orbit traces for the zero-set products")


if __name__ == "__main__":
    polygon()
    avoidance()
