"""Finite checks for BARRIER.md. No numerical verification of the phase estimate."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import comb


def mass(n,r):
    return comb(n,(n+r)//2) if abs(r)<=n and (n+r)%2==0 else 0


def reflection():
    for d in range(1,13):
        pairs=Counter()
        for word in product((-1,1),repeat=d):
            peak=s=strict=0
            for step in word:
                s+=step
                peak=max(s,peak)
                strict+=s>=0
            pairs[peak,s,strict==0]+=1
        assert sum(c for (m,s,b),c in pairs.items() if b)==mass(d-1,(d-1)%2)
        for level in range(1,d+2):
            for r in range(1,d+level+1):
                lhs=sum(c for (m,s,b),c in pairs.items() if m<level and s==level-r)
                assert lhs==mass(d,level-r)-mass(d,level+r)
            exact=sum(c for (m,s,b),c in pairs.items() if m==level-1)
            assert exact==mass(d,level-1)+mass(d,level)


def test(i,q):
    return F((3*i+q*q)%7,6)


def pairs():
    # Group exact formal monomials by phase exponent R and multiply
    # the two-orientation factors. Counts after a pair are fixed.
    for h in range(1,6):
        direct=Counter()
        for word in product((0,1),repeat=2*h):
            q=0
            r=F(0)
            wt=F(1)
            for i,e in enumerate(word):
                q+=e
                r+=F(e<<i,3**q)
                wt*=test(i+1,q)
            key=tuple(word[i]+word[i+1] for i in range(0,2*h,2))
            direct[key,r]+=wt
        split=Counter()
        for key in product(range(3),repeat=h):
            q=0
            row={F(0):F(1)}
            for j,b in enumerate(key):
                new=Counter()
                i=2*j
                for first in range(2):
                    second=b-first
                    if second not in (0,1):
                        continue
                    offset=F(first<<i,3**(q+first))+F(second<<(i+1),3**(q+b))
                    factor=test(i+1,q+first)*test(i+2,q+b)
                    for r,t in row.items():
                        new[r+offset]+=factor*t
                if b==1:
                    assert F(2<<i,3**(q+1))-F(1<<i,3**(q+1))==F(1<<i,3**(q+1))
                q+=b
                row=new
            for r,t in row.items():
                split[key,r]+=t
        assert direct==split


def octave():
    for n in range(1,12):
        counts=Counter()
        for x in range(1<<n,2<<n):
            s=peak=0
            for d in range(1,n+1):
                s+=1-2*(x%2)
                if s>peak:
                    peak=s
                    counts[d,s]+=1
                x=(3*x+1)//2 if x%2 else x//2
        for d in range(1,n+1):
            for a in range(1,d+1):
                assert counts[d,a]*d==a*mass(d,a)*(1<<(n-d))


if __name__=="__main__":
    assert __debug__
    reflection()
    pairs()
    octave()
    print("Killed masses, weighted pair factorizations and initial record counts passed")
