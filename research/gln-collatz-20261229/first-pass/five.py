"""Replay five genuine rational phases with integer arithmetic. Python 3.9+."""
from math import gcd
from itertools import product

offsets = [0,13,9,4,7]
blocks = [(27,17,1334023736,26815128,25800700),
          (30,19,12480152170,262444962,284081026)]
delta = (3**19-2**30)*blocks[0][2] + (2**27-3**17)*blocks[1][2]
assert delta == 2*3**20*26020549 and gcd(26020549,2**27-3**17) == 1
assert (blocks[0][3]-blocks[1][3])%2**27

def segment(x, q, a):
    k = 0
    for _ in range(a):
        e = x%2
        k += e
        x = (3**e*x + q*e)//2
    return x,k

for a,b,c,z,y in blocks:
    assert 2**a*y == 3**b*z+c
    for i,d in enumerate(offsets):
        assert segment(z+d,1,a) == (y+offsets[(i+1)%5],b)

def affine(s):
    n,k,C = 0,0,0
    for t in s:
        a,b,c,_,_ = blocks[t]
        C = 3**b*C + 2**n*c
        n,k = n+a,k+b
    return n,k,C

def replay(s, full=True):
    n,k,C = affine(s)
    D = 2**n - 3**k
    assert len(s)%5 == 1 and k%2 and gcd(n,k)==1 and D>1 and gcd(D,delta)==1
    g = gcd(C,D)
    if full:
        assert g == 1
    Q = D//g
    x = C//g
    y = lo = hi = x
    N = odds = 0
    for t in range(5*n):
        if t%n == 0:
            assert y==x+offsets[t//n]*Q and odds==k*(t//n)
        e = y%2
        if e:
            N = 3*N + 2**t
            odds += 1
        y = (3**e*y+e*Q)//2
        assert y!=x or t==5*n-1
        lo = min(lo,y)
        hi = max(hi,y)
    det = 2**(5*n)-3**(5*k)
    assert y==x and odds==5*k and N*Q==x*det
    assert gcd(N,det)==det//Q
    assert gcd(Q,6)==1 and Q>1
    print(f"L={len(s)}, n={n}, k={k}, period={5*n}, Q bits={Q.bit_length()}, "
          f"full determinant bits={det.bit_length()}, height in ({lo//Q},{hi//Q+1})")

for L,b in [(31,10),(101,33),(281,92)]:
    # The sufficient CRT choice is unnecessary for a finite example.
    # Check coprimality on each example directly.
    s = [((j+1)*b)//L-(j*b)//L for j in range(L)]
    replay(s)
    if L==31:
        p = [j for j in range(1,L-2) if s[j:j+2]==[0,1]]
        seen = set()
        coprime = 0
        for bits in product(range(2),repeat=len(p)):
            v = s[:]
            for j,e in zip(p,bits):
                if e: v[j:j+2]=[1,0]
            n,k,C = affine(v)
            assert C not in seen
            seen.add(C)
            coprime+=gcd(C,2**n-3**k)==1
        print(f"  independent swaps, {coprime}/{len(seen)} give exact denominator")
