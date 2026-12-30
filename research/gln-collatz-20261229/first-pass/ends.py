"""Finite odd-difference checks at the short terminal lengths in Pairs.md.
All bit operations are exact. The shuffle affects speed only.
"""
from itertools import combinations
from random import Random

def numerators(n,k):
    powers=[3**j for j in reversed(range(k))]
    return [sum(b<<i for b,i in zip(powers,indices))
            for indices in combinations(range(n),k)]

def certify(n,k,last):
    # Check every positive odd difference <= last.
    v=numerators(n,k)
    length=last+1+(last%2==0)
    target=((1<<length)-1)//3*2  # ones at odd indices
    w=[x for x in v if x<4*length]
    b=bytearray(max(w)//8+1)
    for x in w: b[x//8]|=1<<(x%8)
    mask=int.from_bytes(b,'little')
    Random(1).shuffle(w)
    bits=0
    for i,x in enumerate(w[:3000]):
        bits|=mask>>x
        if i%50==49 and bits&target==target: break
    # A residual bit can be checked directly, with no cutoff.
    rest=target & ~bits
    if rest:
        s=set(v)
        while rest:
            d=(rest & -rest).bit_length()-1
            if not any(x+d in s for x in v): raise ValueError((n,k,d))
            rest-=1<<d
    print(f"({n},{k}), all positive odd differences through {last}")

for a in range(2,9):
    certify(a,a//2,(1<<(a-1))-1)
for a in range(9,22):
    b=0
    while 9*3**b<2**a: b+=1
    certify(a,b,9*3**b//2)
for a,b in [(22,12),(23,13),(24,14),(25,14)]:
    assert 9*3**b>=2**a
certify(11,6,9*3**6//2)
