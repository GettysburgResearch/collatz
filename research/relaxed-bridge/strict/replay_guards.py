"""Check guarded.cpp's --export output. Run with Python 3.10+.

Reuse the rational rectangle and residue functions from ../grid/replay.py.
Each of the four possible boundary conditions is checked separately.
"""
from functools import cache
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'grid'))
from replay import ALL, NC, Q, U, V, image, index, suffixes, unit

if not __debug__:
    raise RuntimeError('assertions must be enabled')


def read_table(path):
    blob = Path(path).read_bytes()
    stride = NC // 8
    assert len(blob) == 200 * 180 * 4 * stride
    return [int.from_bytes(blob[i:i+stride], 'little')
            for i in range(0, len(blob), stride)]


# The direction is opposite the recursion in the generator.
@cache
def last_digit(a, b, c, left, right):
    if c < -1:
        return False
    if not b:
        return (a, c) == (0, -1) and not (left and right)
    for k in range(min(3, a)+1):
        if right and k >= 2:
            continue
        z, rem = divmod(c - (3**k-1)*2**(b-1), 3**k)
        if not rem and last_digit(a-k, b-1, z, left, k == 3):
            return True
    return False


def check_base(table):
    for a in range(9):
        for b in range(12):
            p, q = 3**a, 2**(b+1)
            for c in range(1, 289, 2):
                u, v = Q(c,p), Q(c,q)
                if not (U[0] <= u < 32 and V[0] <= v < 32):
                    continue
                i = 4*index(u,v)
                low = (-(c*pow(p,-1,q))-1)//2
                xs = sum(1 << x for x in range(low % min(64,q//2),64,q//2))
                target = c*pow(q,-1,p) % p
                bad = sum(xs << (64*y) for y in range(target % min(243,p), 243, p)
                          if y % 3)
                for t in range(4):
                    if bad & table[i+t]:
                        assert last_digit(a,b,c,t//2,t%2), (a,b,c,t)


def check(table):
    valid = sum(ALL << (64*y) for y in unit)
    column = sum(1 << (64*y) for y in unit)
    inverse = [[suffixes(y,k) for k in range(4)] for y in range(243)]
    moves = [[(k, ((3**k*(2*x+1)-1)//4)%64) for k in range(x%2,4,2)]
             for x in range(128)]
    entrance = 0
    for i in range(200):
        top = valid
        for j in range(180):
            pos = 4*(i*180+j)
            if j<20:
                top &= table[pos]
            if not any(table[pos:pos+4]):
                continue

            @cache
            def meet(k, end, l, r):
                span = image(i,j,k,end)
                if not span:
                    return 0
                bits = valid
                for h in span:
                    bits &= table[4*h+2*l+r]
                return bits

            for t in range(4):
                left, right = divmod(t,2)
                row = table[pos+t]
                assert row & ~valid == 0
                if not row:
                    continue
                # First discharge all y columns for both source lifts.
                pre = [meet(k,False,k>=2,right) for k in range(4)]
                for x in range(64):
                    ok = (row >> x) & column
                    if not ok:
                        continue
                    for lift in (x,x+64):
                        possible = 0
                        for k,z in moves[lift]:
                            if not (left and k==3):
                                possible |= pre[k] >> z
                        ok &= possible
                    row ^= ok << x
                if not row:
                    continue
                post = [meet(k,True,left,k==3) for k in range(4)]
                for y in unit:
                    todo = (row >> (64*y)) & ALL
                    if not todo:
                        continue
                    for k, offsets in enumerate(inverse[y]):
                        if offsets and not (right and k>=2):
                            hits = todo
                            for shift in offsets:
                                hits &= post[k] >> shift
                            todo ^= hits
                            if not todo:
                                break
                    assert not todo, (i,j,t,y,todo)
        good = ALL
        for y in unit:
            good &= top >> (64*y)
        entrance |= good
    assert entrance == ALL


if __name__ == '__main__':
    table = read_table(sys.argv[1])
    check_base(table)
    print('Guarded base check passed.', flush=True)
    check(table)
    print('Closure and entrance passed for',sum(t.bit_count() for t in table),'states.')
