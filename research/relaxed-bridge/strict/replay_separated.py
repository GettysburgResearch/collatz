"""Verify separated.cpp's exported witness with exact arithmetic.

Run with Python 3.10+, no extra packages. No discovery sweep is needed.
The forward prefixes are evaluated one legal digit at a time.
"""
from bisect import bisect_left, bisect_right
from fractions import Fraction as F
from functools import cache
from itertools import product
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'grid'))
from replay import ALL, U, V, image, index, unit

if not __debug__:
    raise RuntimeError('assertions must be enabled')

ROWS = [(y,False) for y in unit] + [(y,True) for y in unit if y%9 == 2]
LOOKUP = {key:i for i,key in enumerate(ROWS)}
STRIDE = len(ROWS)*8
FULL = (1 << (STRIDE*8))-1
EDGES = [int(v*320) for v in V]


def read_table(path):
    blob = Path(path).read_bytes()
    assert len(blob) == 200*180*2*STRIDE
    return [int.from_bytes(blob[i:i+STRIDE], 'little')
            for i in range(0,len(blob),STRIDE)]


@cache
def possible(a, b, c, left, right):
    # Remove the final digit, opposite to separated.cpp.
    if c < -1:
        return False
    if not b:
        return (a,c) == (0,-1) and not (left and right)
    for k in range(min(3,a)+1):
        if right and k >= 2:
            continue
        z, rem = divmod(c-(3**k-1)*2**(b-1),3**k)
        if not rem and possible(a-k,b-1,z,left,k>=2):
            return True
    return False


def check_base(table):
    for a in range(9):
        for b in range(12):
            p,q = 3**a, 2**(b+1)
            for c in range(1,289,2):
                u,v = F(c,p), F(c,q)
                if not (U[0] <= u < 32 and V[0] <= v < 32):
                    continue
                pos = 2*index(u,v)
                low = (-(c*pow(p,-1,q))-1)//2
                xs = sum(1 << x for x in range(low%min(64,q//2),64,q//2))
                target = c*pow(q,-1,p) % p
                for y in range(target%min(243,p),243,p):
                    if not y%3:
                        continue
                    for r in range(2 if y%9 == 2 else 1):
                        mask = xs << (64*LOOKUP[y,r])
                        for l in range(2):
                            if table[pos+l] & mask:
                                assert possible(a,b,c,l,r), (a,b,c,l,r)


WORDS = [w for length in (1,2,3) for w in product(range(4),repeat=length)
         if all(k<2 or h<2 for k,h in zip(w,w[1:]))]


def moves(x, left):
    for idx,w in enumerate(WORDS):
        if left and w[0] >= 2:
            continue
        z = x
        for k in w:
            for _ in range(k):
                z = 3*z + 1
            if z % 2:
                break
            z //= 2
        else:
            yield idx,z%64


def reverse_moves(y, right):
    # All 27 lifts separately. Duplicate tests may be shared.
    cases = set()
    for t in range(27):
        choices = []
        for k in range(4):
            if right and k>=2:
                continue
            z = 2*(y+243*t)
            for _ in range(k):
                if z%3 != 1:
                    break
                z = (z-1)//3
            else:
                if z%3:
                    choices.append((k,64*LOOKUP[z%243,k>=2 and z%9==2]))
        cases.add(tuple(choices))
    return sorted(cases)


def corner(u, word):
    scale = F(1)
    for k in word:
        r = 3**k
        if r*u <= 1:
            return None
        scale *= 1-1/(r*u)
        u = (r*u-1)/2
    return u,scale


def first_ranges(i):
    # For a fixed u cell, each corner multiplies v by a fixed rational.
    for w in WORDS:
        lo,hi = corner(U[i],w),corner(U[i+1],w)
        if lo is None or lo[0]<U[0] or hi[0]>32:
            yield None
            continue
        a = bisect_right(U,lo[0])-1
        b = bisect_left(U,hi[0])
        for k in (lo[1],hi[1]):
            assert 0 < k <= 1
        lower = [bisect_right(EDGES,z*lo[1].numerator//lo[1].denominator)-1
                 for z in EDGES]
        upper = [bisect_left(EDGES,-((-z*hi[1].numerator)//hi[1].denominator))
                 for z in EDGES]
        yield a,b,lower,upper,int(w[-1]>=2)


# Transpose a row of 64-bit masks into one column per binary residue.
# In each column, byte r is the corresponding bit for target row r.
PLANE = [bytes((k>>b)&1 for k in range(256)) for b in range(8)]
EMPTY = [0]*64


def columns(bits):
    if not bits:
        return EMPTY
    raw = bits.to_bytes(STRIDE,'little')
    return [int.from_bytes(byte_col.translate(plane),'little')
            for b in range(8) for byte_col in [raw[b::8]] for plane in PLANE]


def first_bits(table, j, rng):
    if rng is None:
        return EMPTY
    a,b,lower,upper,guard = rng
    low,high = lower[j],upper[j+1]
    if low<0 or high>180:
        return EMPTY
    assert a<b and low<high
    mask = FULL
    for x in range(a,b):
        for y in range(low,high):
            mask &= table[2*(180*x+y)+guard]
            if not mask:
                return EMPTY
    return columns(mask)


def check(table):
    forward = [[list(moves(x,l)) for x in range(512)] for l in range(2)]
    backward = [reverse_moves(y,r) for y,r in ROWS]
    entrance = 0
    for i in range(200):
        top = FULL
        ranges = list(first_ranges(i))
        for j in range(180):
            pos = 2*(i*180+j)
            if j<20:
                top &= table[pos]
            if not (table[pos] or table[pos+1]):
                continue
            last = [image(i,j,k,True) for k in range(4)]
            pre = None
            for l in range(2):
                todo = table[pos+l]
                if not todo:
                    continue
                post = []
                for span in last:
                    mask = FULL if span else 0
                    for cell in span:
                        mask &= table[2*cell+l]
                    post.append(mask)
                # First discharge suffix choices, allowing a fresh choice
                # for each ternary lift. Test the remaining bits by prefix.
                for y,tests in enumerate(backward):
                    accepted = (todo >> (64*y)) & ALL
                    if not accepted:
                        continue
                    for candidates in tests:
                        valid = 0
                        for k,shift in candidates:
                            valid |= post[k] >> shift
                        accepted &= valid
                        if not accepted:
                            break
                    todo ^= accepted << (64*y)
                if not todo:
                    continue
                if pre is None:
                    pre = [first_bits(table,j,rng) for rng in ranges]
                for x,need in enumerate(columns(todo)):
                    if not need:
                        continue
                    for t in range(x,512,64):
                        valid = 0
                        for word,out in forward[l][t]:
                            valid |= pre[word][out]
                            if valid & need == need:
                                break
                        assert valid & need == need, (i,j,t,l)
        good = ALL
        for y in range(len(unit)):
            good &= top >> (64*y)
        entrance |= good

    for x in range(256):
        t = (3*x+1)//2 if x%2 else x//2
        v = 9*t+2
        et = (3*v+1)//2 if v%2 else v//2
        assert any(entrance >> (z%64) & 1 for z in (x,t,et))
    print('Entrance:',hex(entrance))


if __name__ == '__main__':
    data = read_table(sys.argv[1])
    check_base(data)
    print('Backward base check passed.',flush=True)
    check(data)
    print('All checks passed for',sum(v.bit_count() for v in data),'states.')
