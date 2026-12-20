"""The guarded multiple-of-three simulation in THREE.md."""
from argparse import ArgumentParser
from bisect import bisect_left
from functools import lru_cache
from itertools import product

import one_unit as u


@lru_cache(maxsize=4)
def table(n,L):
    P = n-4*L-n.bit_length()
    return sorted((a<<P) >> a.bit_length() for a in (3**q for q in range(1,n+4)))


def guard(z,p=3):
    if z%2 == 0:
        return False
    m = z.bit_length()
    par = u.layout(m,p)
    if not par:
        return False
    _,n,L,_,_,_ = par
    a = table(n,L)
    for e in (m-1,m,m+1):
        y = (z << (n-4*L-n.bit_length())) >> e
        i = bisect_left(a,y-2)
        if i < len(a) and a[i] <= y+2:
            return True
    return False


def W(x,p=3):
    if x%6 != 3 or not guard(x//3,p):
        return u.T(x)
    # The extended guard A has already passed. Use the unguarded controller.
    z = x//3
    t,n,L,B,H,R = u.layout(z.bit_length(),p)
    if 5*z >= 7*H:
        return 3*(u.rise(z) if z<5*H else u.contract(z))
    a = u.centers(t,p)
    i = bisect_left(a,z-R)
    if i>L or a[i]>z+R:
        return 3*u.contract(z)
    k = (z+1)//2
    if i==L:
        return 3*(u.contract(z) if u.read(k,i,t*t) else u.rise(z))
    j,r = divmod(i,u.h)
    w = u.next_anchor(u.back(k,r),j+1,u.update(k,i,j+1,t))
    y = u.T(z)
    if w is None:
        return 3*y
    v = 2*u.back(w,u.h-r-1)-1
    return 3*(v if abs(v-y)<=1 else y)


def check(bits):
    s = bits
    while len(s)>1:
        s = [(110>>(4*a+2*b+c))&1 for a,b,c in zip(s,s[1:],s[2:])]
    X = u.encode(bits)
    x = 3*X
    assert x.bit_length() == X.bit_length()+2
    for j in range(8):
        y = x << j
        for _ in range(j):
            assert W(y)==u.T(y)
            y = W(y)
        assert y == x and W(y)!=u.T(y)
    for i in range((3*X).bit_length()):
        assert x%3 == 0
        if x%2:
            assert guard(x//3)
        y = W(x)
        assert y-u.T(x) in ((-2,1,4) if x%2 else (0,))
        x = y
        if x < 3*X:
            assert s[0] == 1
            return 1
    assert s[0] == 0
    return 0


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions.")
    ap = ArgumentParser()
    ap.add_argument("--long",action="store_true")
    opt = ap.parse_args()
    for t in ((1,2) if opt.long else (1,)):
        words = list(product((0,1),repeat=2*t+1))
        yes = sum(check(bits) for bits in words)
        print("time",t,"length",512*t**3+2,"tested",len(words),"yes",yes)
    for x in range(1,10001):
        if x%2:
            assert u.T(x)%3 == 2
        if x%3 == 0:
            assert u.T(2*x) == x
    print("inverse-ray checks through 10000")
