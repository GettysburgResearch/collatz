"""Exact finite identities in CONTIGUOUS, with arbitrary final trit weights."""
from collections import Counter
from fractions import Fraction as F
from itertools import product

def T(x):
    return (3*x+1)//2 if x%2 else x//2

def inv(y, w):
    for e in w:
        if e:
            if y%3!=2:
                return 0
            y=(2*y-1)//3
        else:
            y*=2
    return y

def mass(w):
    return F(3**sum(w),2**len(w))

def weight(x):
    return (x%9)**2 if x%3 else 0

def check():
    count=0
    for b in range(1,8):
        for u in product((0,1),repeat=b):
            r=sum(u)
            modulus=3**(r+2)
            assert sum(3**r*weight(inv(x,u)) for x in range(1,modulus+1))==modulus*sum(map(weight,range(9)))//9
            for y in [1,2,5,11,23,97]:
                for v in product((0,1),repeat=4):
                    x=inv(y,v)
                    if x:
                        assert inv(x,u)==inv(y,v+u)
                        assert mass(v+u)*weight(inv(y,v+u))==mass(v)*3**r*weight(inv(x,u))/2**b
                        count+=1
    max_mult=0
    for start in range(1,3001):
        buckets=Counter()
        x,q=start,0
        for n in range(100):
            l=n-(3**q).bit_length()+1
            if 3**q>1:
                l-=1
            R=F(2**n,3**q)
            assert F(2)**l<=R<F(2)**(l+1)
            assert start<=x*R
            buckets[x,l]+=1
            q+=x%2
            x=T(x)
        for (y,l),times in buckets.items():
            assert times<=(3 if y in (1,2) else 1)
            max_mult=max(times,max_mult)
    print("Weighted concatenations",count,"largest overlap",max_mult)

if __name__=="__main__":
    check()

