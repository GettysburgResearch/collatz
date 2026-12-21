"""Autonomous sparse rule, Rule 110 encoder, and direct positive-integer tests."""
from functools import lru_cache
from itertools import product
from argparse import ArgumentParser
from check_collatz_weighted_sums import (shape,slots,local,rule110,ACTIVE,IDLE)


@lru_cache(maxsize=None)
def params(t):
    ds,g = shape(t)
    r,B = t+8,t+12
    V = 3**r
    q,K = g*r,g*B
    s = 2*q
    mod = 1<<s
    d = 3*sum(pow(V,-u,mod) << (B*u) for u in ds) % mod
    assert d % (1<<(10*B+1)) == 1<<(10*B)
    return B,V,q,K,s,d


@lru_cache(maxsize=64)
def scale(bits,p):
    if bits < 2**15:
        return None
    t = 1<<((bits.bit_length()-16)//p)
    B,V,q,K,s,d = params(t)
    return ((1<<B)-1,d,t)


@lru_cache(maxsize=None)
def prefix(t,p):
    B,V,q,K,s,d = params(t)
    A = (1<<15)*t**p
    for a in range(A,A+5):
        h = 3**(a+q)
        k = h.bit_length()
        if 7*(1<<k) <= 10*h and 20*h <= 19*(1<<k):
            break
    else:
        raise AssertionError("no phase")
    b = k-a-s
    assert b>=5 and 2*(k+1)<(1<<p)*A
    return a,b,k


@lru_cache(maxsize=8)
def residue_data(t,p):
    a,b,k = prefix(t,p)
    M = 3**a
    return M,pow(2,-b,M)


def guard(x,t,p):
    """Only the subexponential exceptional set. Try the unique possible block."""
    B,V,q,K,s,d = params(t)
    M,inv = residue_data(t,p)
    lo,hi = -1,K//B
    while hi-lo>1:
        i = (lo+hi)//2
        if x<<(B*i) >= (M*V**i)<<s:
            lo = i
        else:
            hi = i
    if lo < 0:
        return False
    w = V**lo
    y = x<<(B*lo)
    if 4*y >= 9*((M*w)<<s):
        return False
    return (y+w*inv) % M < 1<<(6*q)


def step(x,p=4,thin=True):
    """No launch or counter is consulted."""
    if x%2 == 0:
        return x>>1
    data = scale(x.bit_length(),p)
    d = 0
    if data is not None:
        mask,bump,t = data
        if (81*(x & mask)+543)&mask == 0 and (not thin or guard(x,t,p)):
            d = bump
    return (3*x+1+d)>>1


def encode(bits,p=4):
    t = (len(bits)-1)//2
    assert t > 0 and not t&(t-1) and p >=4
    ds,g,live = slots(bits)
    B,V,q,K,s,d = params(t)
    r = t+8
    C = 0
    for j in range(g):
        k = sum(j-u in live for u in ds)
        v = local(125 if j in live else 250,r) + V*(k+live.get(j,0))
        C = C*V+(v<<(B*j))
    a,b,k = prefix(t,p)
    z = (-C * pow(3,-q,1<<s)) % (1<<s)
    # 3^a u = 1+2^b z mod 2^(b+s), using an explicit inverse of three.
    modulus = 1<<(b+s)
    inv = pow(3,-1,modulus)
    u = ((1+(z<<b))*pow(inv,a,modulus)) % modulus
    assert u%2 == 1 and (3**a*u-1) % modulus == z<<b
    x = ((modulus+u)<<a)-1
    assert x.bit_length() == k+1
    return x


def orbit(x,p=4,fast=False):
    """Check actual first drop. Fast mode batches the initial 1-run then 0-run."""
    h = x.bit_length()
    i = seen = 0
    y = x
    if fast:
        a = ((x+1)&-(x+1)).bit_length()-1
        u = (3**a)*((x+1)>>a)-1
        b = (u&-u).bit_length()-1
        assert b>=5
        y = u>>b
        i = a+b
        assert i<h and y>x
    while i<h:
        if y%32==17:
            data = scale(y.bit_length(),p)
            if data and (81*(y&data[0])+543)&data[0]==0:
                seen += 1
        old = y
        y = step(y,p)
        if old%32 == 17:
            # All intended evaluations agree with the simpler rule.
            assert y == step(old,p,thin=False)
        i += 1
        if y<x:
            return i,seen
    return None,seen


def local_checks():
    for u in range(256):
        v=u
        tape = ""
        for _ in range(8):
            tape += str(v%2)
            v = (3*v+1)//2 if v%2 else v//2
        assert (u%32==17) == tape.startswith('10100')
        assert ((81*u+543)%256==0) == (tape=='10100101')
    for rows in (ACTIVE,IDLE):
        for z,row in enumerate(rows):
            word = "1"*4+''.join('01'[i in row] for i in range(8))+"1"*5
            assert [j-4 for j in range(12) if word[j:j+5]=="10100"] == (
                 [0] if rows is ACTIVE and z==2 else [])
    print("All 256 residues and six padded rows passed.")


def main():
    if not __debug__:
        raise SystemExit("Run without -O.")
    ap = ArgumentParser()
    ap.add_argument("--long",action="store_true")
    opt = ap.parse_args()
    local_checks()
    words = list(product((0,1),repeat=3))
    if opt.long:
        words += [(0,)*5,(0,0,0,0,1)]
    for w in words:
        x = encode(w)
        result,bumps = orbit(x,fast=len(w)>3)
        assert result == (x.bit_length()-1 if rule110(w) else None)
        print("".join(map(str,w)),"length",x.bit_length(),"first drop",result,"changes",bumps)


if __name__ == "__main__":
    main()
