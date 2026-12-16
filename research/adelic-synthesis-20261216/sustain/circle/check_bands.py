"""Exact arithmetic checks for BANDS.md, not the asymptotic bounds."""
from fractions import Fraction
from itertools import product


def floor_power(x,b):
    p=1
    while p*b<=x:
        p*=b
    return p


def point(x,b):
    return Fraction(x,floor_power(x,b))


for x in range(1,1200):
    for b in (2,3):
        if b==2 and x%2==0:
            continue
        v=point(x,b)
        for d in range(4):
            for m in range(1,4):
                size=b**m
                j=int(v*b**(d+m))%size
                p=floor_power(x,b)
                assert j==((x*b**(d+m))//p)%size
        u=x%2
        z=(3**u*x+u)//2
        if b==2:
            while z%2==0:
                z//=2
        ratio=point(z,b)/v
        correction=Fraction(3*x+u,3*x)
        target=3 if b==2 else Fraction(1,2)
        scale=ratio/correction/target
        while scale>1:
            scale/=b
        while scale<1:
            scale*=b
        assert scale==1

mods=(32,27,25)
H=Fraction(1234,3)
for h in product(range(-4,5),repeat=3):
    if not any(h):
        continue
    A=H*sum(Fraction(k,m) for k,m in zip(h,mods))
    assert H/(32*27*25)<=abs(A)<=3*4*H/25
    for x in (431,537,671,814):
        assert H<=x<2*H
        assert (A*x/H)%1 == sum(k*(Fraction(x,m)%1) for k,m in zip(h,mods))%1
print("Folded words, both rotations and joint CRT frequencies passed.")
