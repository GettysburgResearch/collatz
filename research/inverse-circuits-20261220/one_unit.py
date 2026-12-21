"""Autonomous first descent with a signed unit correction at odd inputs.

All calls to step receive the current integer only. The optional exponent p
selects a fixed map. No orbit data are passed down the calls.
"""
from argparse import ArgumentParser
from functools import lru_cache
from itertools import product
from random import Random
from bisect import bisect_left

h = 16


def T(x):
    return (3*x+1)//2 if x%2 else x//2


def contract(x):
    """One controlled shortcut at an odd input, realizing a contracting block."""
    k = (x+1)//2
    y = 3*k-1
    if k%4 != 3:
        return y+((2-y+1)%4-1)
    if k%8 == 7:
        return y
    z = (3*k)//2
    # z = 12m+4. The two choices give 9m+3 and 9m+4 after gap 2.
    v = z + int((3*z//4)%4==3)
    return 2*v-1


def rise(x):
    y = T(x)
    return y if y%2 else y+1


def back(k,r):
    for _ in range(r):
        k = (2*k+1)//3
    return k


@lru_cache(maxsize=512)
def data(j):
    i = h*j
    v = 3**i
    m = v.bit_length()-1-i-4
    return v,i+m


def read(k,i,j):
    """Digit j at current date i, from the current half-state k."""
    _,d = data(j)
    return ((k << (i + d-h*j))//(3**i)) & 1


def start(k,i):
    """The unique nearest odd integer to k/(3/2)^i."""
    return 2*((k<<i)//(2*3**i))+1


def next_anchor(k,j,b):
    """An h-step descendant carrying bit b. Return None off the coded paths."""
    u = k
    for _ in range(h):
        u = (3*u)//2
    v,d = data(j)
    for w in range(u+(1-u)%4,u+129,4):
        q,r = divmod(w<<d,v)
        if q%2==b and v<=4*r<=3*v and back(w,h)==k:
            return w
    return None


def row(t,j):
    # The jth symbol, numbered from 1, belongs to the row a, position c.
    for a in range(1,t+1):
        end = a*(2*t-a)
        if j<=end:
            width = 2*(t-a)+1
            return a,j-(end-width)-1
    raise ValueError("bad slot")


def update(k,i,j,t):
    a,c = row(t,j)
    if a==1:
        w = (start(k,i)-1)//2
        b,c1,d = [(w>>(c+y))&1 for y in range(3)]
    else:
        r = (a-2)*(2*t-(a-2))+c+1
        b,c1,d = [read(k,i,r+y) for y in range(3)]
    return (c1|d) & (1-(b&c1&d))


@lru_cache(maxsize=64)
def layout(m,p):
    t = 1
    while 512*t**p-1<=m:
        n,L = 512*t**p,h*t*t
        if m<=n+L+6:
            B = 3<<(n-2)
            H = (B*3**L)>>L
            W = (n+1)<<(3*L)
            return t,n,L,B,H,W
        t += 1
    return None


@lru_cache(maxsize=8)
def centers(t,p):
    n,L = 512*t**p,h*t*t
    B = 3<<(n-2)
    return tuple((B*3**i)>>i for i in range(L+1))


@lru_cache(maxsize=4)
def mantissas(n,L):
    # All ordinary 3^q times a power of two, using their leading n-4L-bitlength(n) bits.
    u = 1
    prec = n-4*L-n.bit_length()
    a = []
    for _ in range(n+1):
        u *= 3
        a.append((u<<prec)>>u.bit_length())
    return sorted(a)


def near_power(x,n,L):
    m = x.bit_length()
    a = mantissas(n,L)
    for e in (m-1,m,m+1):
        y = (x<<(n-4*L-n.bit_length()))>>e
        i = bisect_left(a,y-2)
        if i<len(a) and a[i]<=y+2:
            return True
    return False


def step(x,p=3):
    if x%2==0:
        return x//2
    y = T(x)
    par = layout(x.bit_length(),p)
    if not par:
        return y
    t,n,L,B,H,W = par
    if not near_power(x,n,L):
        return y
    if 5*x>=7*H:
        return rise(x) if x<5*H else contract(x)
    a = centers(t,p)
    i = bisect_left(a,x-W)
    if i>L or a[i]>x+W:
        return contract(x)
    k = (x+1)//2
    if i==L:
        return contract(x) if read(k,i,t*t) else rise(x)
    j,r = divmod(i,h)
    u = back(k,r)
    b = update(k,i,j+1,t)
    w = next_anchor(u,j+1,b)
    if w is None:
        return y
    candidate = 2*back(w,h-r-1)-1
    return candidate if abs(candidate-y)<=1 else y


def encode(bits,p=3):
    t = (len(bits)-1)//2
    assert t>=1 and len(bits)==2*t+1 and p>=3
    return (3<<(512*t**p-2))+4*sum(x<<i for i,x in enumerate(bits))+1


def trace(bits,p=3):
    """Compare actual orbit with a separate cellular automaton and exact digits."""
    t = (len(bits)-1)//2
    s = list(bits)
    tape = []
    while len(s)>1:
        s = [(110>>(4*a+2*b+c))&1 for a,b,c in zip(s,s[1:],s[2:])]
        tape.extend(s)
    x = encode(bits,p)
    k0 = (x+1)//2
    y = x
    edits = 0
    down = None
    ratios = (512*t**p,h*t*t)
    for i in range(x.bit_length()):
        if i<=h*t*t:
            assert y%2 and start((y+1)//2,i) == k0
            if i%h==0:
                assert i==0 or (y+1)//2%4==1
                for j in range(1,i//h+1):
                    assert read((y+1)//2,i,j)==tape[j-1]
        assert near_power(y,*ratios)
        z = step(y,p)
        assert z>0 and abs(z-T(y))<=y%2
        edits += z!=T(y)
        y = z
        if y<x:
            down = i+1
            break
    assert bool(down)==bool(tape[-1]), (bits,down)
    if down:
        assert h*t*t<down<=16*h*t*t
    return down,edits


def main():
    if not __debug__:
        raise SystemExit("Use assertions.")
    ap = ArgumentParser()
    ap.add_argument("--long",action="store_true")
    opt = ap.parse_args()
    rng = Random(20261220)
    for k in range(1,5000,2):
        for b in (0,1):
            v = next_anchor(k,1,b)
            assert v and v%4==1 and back(v,h)==k
    for t in (1,2,3,4) if opt.long else (1,2):
        bits = (list(product((0,1),repeat=2*t+1)) if t<=2 else
                [(0,)*(2*t+1),(0,)*(2*t)+(1,)]+
                [tuple(rng.randrange(2) for _ in range(2*t+1)) for _ in range(2)])
        runs = [trace(b) for b in bits]
        print("t",t,"bits",512*t**3,"tests",len(bits),"yes",sum(bool(d) for d,_ in runs),
              "drop dates",sorted(set(d for d,_ in runs if d)),"max changes",max(e for _,e in runs))


if __name__ == "__main__":
    main()
