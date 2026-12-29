"""Independent verification of the cap-three grid exported by slots.cpp.

Build slots.cpp and run it with --export, then python -B replay.py slots.bin.
No third-party packages. The file is a proposed witness, not trusted input.
"""
from bisect import bisect_left, bisect_right
from fractions import Fraction as Q
from functools import cache
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError('assertions must be enabled')

def edges(start):
    return [Q(i, 20) * 2**max(e, 0) / 2**max(-e, 0)
            for e in range(start, 5) for i in range(20, 40)] + [Q(32)]

U, V = edges(-5), edges(-4)
unit = [y for y in range(243) if y % 3]
ALL = (1 << 64) - 1
NC = 243 * 64

def read_table(filename):
    blob = Path(filename).read_bytes()
    stride = NC // 8
    assert len(blob) == 200 * 180 * stride
    return [int.from_bytes(blob[i:i+stride], 'little')
            for i in range(0, len(blob), stride)]

def index(u, v):
    assert U[0] <= u < U[-1] and V[0] <= v < V[-1]
    return (bisect_right(U, u)-1)*180 + bisect_right(V, v)-1

@cache
def suffix_test(a, b, c):
    # Rebuild a slot at the end, independently of the prefix recursion.
    if c < -1:
        return False
    if not b:
        return (a, c) == (0, -1)
    for k in range(min(3, a)+1):
        z, rem = divmod(c - (3**k-1)*2**(b-1), 3**k)
        if rem == 0 and suffix_test(a-k, b-1, z):
            return True
    return False

def check_base(table):
    for a in range(9):  # 3^9 > 288*32
        for b in range(12):  # 2^13 > 288*16
            p, q = 3**a, 2**(b+1)
            for c in range(1, 289, 2):
                u, v = Q(c,p), Q(c,q)
                if not (U[0] <= u < 32 and V[0] <= v < 32):
                    continue
                if suffix_test(a,b,c):
                    continue
                z = table[index(u,v)]
                low = (-(c*pow(p,-1,q))-1)//2
                xbits = sum(1 << x for x in range(low % min(64,q//2),64,q//2))
                target = c*pow(q,-1,p) % p
                for y in range(target % min(243,p), 243, p):
                    if y % 3:
                        assert not (z & (xbits << (64*y))), (a,b,c,y)

def image(i, j, k, end):
    # Push separate rational corners through the endpoint equations.
    r = 3**k
    def step(u,v):
        if end:
            newv = (2*v - (r-1)//2) / r
            return u*newv*r/(2*v), newv
        newu = (u*r - 1)/2
        return newu, v*2*newu/(u*r)
    l,h = step(U[i],V[j]), step(U[i+1],V[j+1])
    if l[0]<U[0] or l[1]<V[0] or max(h)>32:
        return []
    return [a*180+b for a in range(bisect_right(U,l[0])-1,bisect_left(U,h[0]))
            for b in range(bisect_right(V,l[1])-1,bisect_left(V,h[1]))]

# For each suffix, enumerate all possible predecessor residues z mod 243.
# 4y = 3^k (2z+1)-1; only accept y when all 3^k solutions are units.
def suffixes(y,k):
    r = 3**k
    sol = [z for z in range(243) if (4*y+1-r*(2*z+1))%243==0]
    return [64*z for z in sol] if len(sol)==r and all(z%3 for z in sol) else []

def check(table):
    valid = sum(ALL << (64*y) for y in unit)
    inverse = [[suffixes(y,k) for k in range(4)] for y in range(243)]
    # The two first-block choices for each actual x modulo 128.
    moves = [[(k, ((3**k*(2*x+1)-1)//4)%64) for k in range(x%2,4,2)]
             for x in range(128)]
    entrance = 0
    for i in range(200):
        top = valid
        for j in range(180):
            row = table[i*180+j]
            assert row & ~valid == 0
            if j<20:
                top &= row
            if not row:
                continue
            def meet(k, end):
                span = image(i,j,k,end)
                if not span:
                    return 0
                bits = valid
                for h in span:
                    bits &= table[h]
                return bits
            pre = [meet(k,False) for k in range(4)]
            post = [meet(k,True) for k in range(4)]
            for y in unit:
                todo = (row >> (64*y)) & ALL
                if not todo:
                    continue
                for k, offsets in enumerate(inverse[y]):
                    if offsets:
                        hits = todo
                        for shift in offsets:
                            hits &= post[k] >> shift
                        todo ^= hits
                        if not todo:
                            break
                if todo:
                    p = [(bits >> (64*y)) & ALL for bits in pre]
                    while todo:
                        x = (todo & -todo).bit_length()-1
                        for lift in (x,x+64):
                            assert any(p[k]>>z & 1 for k,z in moves[lift]), (i,j,lift,y)
                        todo &= todo-1
        good = ALL
        for y in unit:
            good &= top >> (64*y)
        entrance |= good
    assert entrance==ALL

if __name__ == '__main__':
    table = read_table(sys.argv[1])
    check_base(table)
    print('Backward base check passed.', flush=True)
    check(table)
    print('Closure and entrance passed for',sum(t.bit_count() for t in table),'states.')
