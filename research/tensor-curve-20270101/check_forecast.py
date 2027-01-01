"""Finite tests for the discrete steps of Forecast and Twists."""
from itertools import product
from math import prod
from fractions import Fraction as F
from random import Random

rng = Random(270)

def det(M):
    if not M:
        return 1
    return sum((-1)**i * m * det([row[:i]+row[i+1:] for row in M[1:]])
               for i,m in enumerate(M[0]))

def combine(e, h):
    return prod(F(b)**a for a,b in zip(e,h))

def cofactors(d):
    h=[F(p,q) for p,q in [(5,7),(11,13),(17,19),(23,29)][:d]]
    checks=0
    for _ in range(300):
        cols=[[rng.randint(-7,7) for _ in range(d)] for _ in range(d+1)]
        coeff=[(-1)**j*det(cols[:j]+cols[j+1:]) for j in range(d+1)]
        if not any(coeff):
            continue
        for k in range(d):
            assert sum(a*v[k] for a,v in zip(coeff,cols))==0
        assert combine(coeff,[combine(e,h) for e in cols])==1
        checks+=1
    return checks

def groups(d, side):
    # Ratios in each class are powers of the same d generators.
    # The shifted exponent vectors can be recovered on d coordinates.
    axes=[5,7,11][:d]
    gens=[F(p,q) for p,q in zip(axes,[13,17,19])]
    box=list(product(range(side),repeat=d))
    count=0
    for _ in range(30):
        classes={}
        for a in box:
            classes.setdefault(rng.randrange(max(1,len(box)//4)),[]).append(a)
        seen={}
        for v in classes.values():
            top=max(v)
            assert all(a==top or min(x-y for x,y in zip(a,top))<0 for a in v)
            for a in v:
                z=combine(a,gens)
                seen[a]=tuple(next(k for k in range(side) if z.numerator % p**(k+1)) for p in axes)
                assert a==seen[a]
            t=3
            assert sum(max(seen[a])<t for a in v)<=t**d
            count+=1
    return count

def triangular():
    count=0
    for d in range(1,7):
        for _ in range(15):
            matrix=[[int(i==j) if i>=j else rng.randrange(5) for j in range(d)] for i in range(d)]
            assert det(matrix)==1
            for mod in (2,3,4):
                for u in product(range(mod),repeat=d):
                    if any(u):
                        row=max(i for i,x in enumerate(u) if x)
                        assert sum(a*b for a,b in zip(matrix[row],u))%mod==u[row]
                        count+=1
    return count

if __name__=="__main__":
    print(sum(cofactors(d) for d in (1,2,3)), "minor dependencies,",
          sum(groups(d, 8) for d in (1,2,3)), "class endpoints,",
          triangular(),"modular witnesses")
