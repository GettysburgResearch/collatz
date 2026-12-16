"""Exact rational certificates for the inequalities in QUARTIC.md.

To check, run python check_quartic.py. No external packages needed.
Use --generate to recompute dual witnesses with scipy.optimize.linprog.
The proof uses only the independently checked integer combinations.
"""
from fractions import Fraction as F
import itertools
import json
from pathlib import Path
import sys

class Form(tuple):
    def __add__(self, other):
        if other == 0:
            return self
        return Form(x+y for x,y in zip(self,other))
    __radd__=__add__
    def __mul__(self, other):
        return Form(other*x for x in self)
    __rmul__=__mul__
    def __neg__(self):
        return self*(-1)
    def __sub__(self, other):
        return self+(-other)
    def __truediv__(self, other):
        return self*F(1,other)

I = range(1,5)
J = range(1,4)
edges = list(itertools.combinations(I,2))
dim = 3*len(I)+2*len(edges)
variables = iter(Form(int(i==j) for j in range(dim)) for i in range(dim))
L,H,e = ({i:next(variables) for i in I} for _ in range(3))
q,m = ({ij:next(variables) for ij in edges} for _ in range(2))
K = {i:L[i]-H[i] for i in I}
d = F(3691,10_000)
assert 3**6309 < 2**10000
M = m[1,4]
u = (sum(L[i] for i in J)-L[4])/2
v = (L[3]+L[4]-L[1]-L[2])/2
den = e[1]+e[2]+q[1,2]
E = sum(H[i] for i in J)-m[1,2]-m[2,3]
delta = (3*d-1)*L[4]-sum(e.values())

# Every row here is >= 0. Every variable lies in [0,L4].
def common():
    for i in I:
        yield d*L[i]-H[i]
        yield H[i]-e[i]
        matched=sum(q[p] for p in edges if i in p)
        leftover=L[i]-2*e[i]-matched
        yield leftover
        yield -leftover
    for i,j in edges:
        yield L[j]-L[i]
        yield H[i]-m[i,j]
        yield m[i,j]+d*(L[j]-L[i])-H[j]
        yield L[j]-K[i]-m[i,j]-q[i,j]
        if j==4:
            yield H[i]+H[j]-m[i,j]-e[i]-e[j]-q[i,j]
        for k in range(i+1,j):
            yield m[i,k]-m[i,j]
            yield m[k,j]-m[i,j]
    yield 2*e[4]+u-K[1]
    yield 2*den+v-K[1]-M

def branches():
    for Q in [2*K[1],K[4]]:
        for W in [m[3,4],2*M]:
            rows=list(common())
            rows.extend((2*K[1]-Q,K[4]-Q,m[3,4]-W,2*M-W))
            rows.extend((5*den+v+E-Q-M,5*e[4]+u+E-Q-W))
            for order in itertools.permutations(J):
                extra=[]
                for i,j in edges:
                    if j==i+1:
                        continue
                    k=next(a for a in order if i<=a<j)
                    extra.append(m[i,j]-m[k,k+1])
                yield rows+extra,Q,W

def targets(Q,W):
    # Prove each displayed form is strictly positive.
    for P in [3*K[1],K[4]]:
        yield 'frame',P+3*Q+4*W-14*e[4]-4*u-6*E,[]
    yield 'diagonal',M/2-delta,[]
    yield 'separated',L[3]-L[1],[]
    yield 'low-linear',3*K[1]/2+M-L[3],[]
    yield 'linear-single',Q-K[3],[]
    yield 'linear-double-12',Q-L[3],[K[1]-K[2]]
    yield 'linear-double-23',Q-L[3],[K[2]-K[3]]
    yield 'ordinary',2*L[1]+e[4]-2*K[3]-d*L[3],[]
    yield 'special',L[1]+L[3]+e[4]-K[2]-K[3]-d*(L[2]+L[3]),[]

def problems():
    for i,(rows,Q,W) in enumerate(branches()):
        for j,(label,obj,more) in enumerate(targets(Q,W)):
            yield f'{i}.{j}.{label}',rows+more,obj

DEN = 10**8
def witness(rows,target):
    from scipy.optimize import linprog
    # Find a nonnegative combination with a small strictly positive margin.
    import numpy as np
    M=np.array(rows,dtype=float).T
    goal=np.array(target,dtype=float)-1e-3*np.array(L[4])
    res=linprog(np.ones(len(rows)),A_ub=M,b_ub=goal,bounds=(0,None),method='highs')
    if not res.success:
        raise RuntimeError(res.message)
    return [[j,round(v*DEN)] for j,v in enumerate(res.x) if v*DEN>=.5]

def check(rows,target,weights):
    # Subtract the given nonnegative combination. Any positive residual
    # coefficient can be discarded, except for L4=1. Bound all negative
    # residual coefficients by replacing their variable by its upper bound 1.
    for j,v in weights:
        assert type(j)==int and 0<=j<len(rows)
        assert type(v)==int and v>=0
        target=target-rows[j]*F(v,DEN)
    return sum(x for x,a in zip(target,L[4]) if x<0 or a==1)

if __name__=='__main__':
    path=Path(__file__).with_name('quartic_cert.json')
    gen='--generate' in sys.argv
    cert={} if gen else json.loads(path.read_text())
    values={}
    for name,rows,obj in problems():
        if gen:
            cert[name]=witness(rows,obj)
        slack=check(rows,obj,cert[name])
        if slack<=0:
            print(name,slack)
        values[name]=slack
    assert set(cert)==set(values) and min(values.values())>0
    if gen:
        path.write_text(json.dumps(cert,separators=(',',':'))+'\n')
    print(len(values),'strict inequalities. Minimum certified slack',min(values.values()))
