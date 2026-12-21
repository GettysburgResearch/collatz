"""Finite checks for the consecutive-winner and shifted-prefix test.

Python 3.10+. No external packages. Run with assertions enabled.
The maximum over inverse paths and the forward prefix search are independent.
"""
from functools import lru_cache
from fractions import Fraction


def odd_step(x):
    u = 3*x+1
    a = (u & -u).bit_length()-1
    return u >> a, a


def pred(y):
    for b in (1,2,3,4):
        u = (y << b)-1
        if u % 3 == 0 and u % 9:
            return u//3, b
    raise ValueError("Need an odd unit")


@lru_cache(maxsize=None)
def intercept(depth,residue):
    """Largest affine intercept among unit launches. Input reduced mod 3^(d+1)."""
    if depth == 0:
        return Fraction(0)
    best = Fraction(0)
    for gap in range(1,depth+5):
        p = (residue << gap)-1
        if p % 3 == 0 and p % 9:
            prev = (p//3) % (3**depth)
            val = (1+3*intercept(depth-1,prev))/(1 << gap)
            best = max(best,val)
    return best


def wins(x,depth,terminal,halvings):
    v = intercept(depth,terminal % (3**(depth+1)))
    score = terminal - Fraction(3**depth*x,1 << halvings)
    assert v >= score
    return v == score


def prefixes(y):
    # (r,z) with y=3*2^r*z+c, 0<c<2^r and z an odd unit.
    candidates = []
    for r in range(1,y.bit_length()):
        h = y >> r
        if h % 6 == 3 and h % 9:
            z = h//3
            assert 0 < y-3*(z<<r) < 1 << r
            candidates.append((r,z))
    return candidates


def paths(x,depth):
    a = 0
    yield x,a
    for _ in range(depth):
        x,b = odd_step(x)
        a += b
        yield x,a


def optimize(v,n):
    """Best launch at each odd depth for v. No inverse tree or score oracle."""
    assert v > 0 and v % 2 == 1 and v % 3
    y,a = v,0
    yield y,a
    for j in range(1,n+1):
        chosen = None
        for r,z in reversed(prefixes(y)):
            if a-r < j:
                continue
            x,b = z,0
            for _ in range(j):
                x,step = odd_step(x)
                b += step
                if b > a-r:
                    break
            if (x,b) == (v,a-r):
                chosen = z,b
                break
        if chosen is None:
            p,b = pred(y)
            chosen = p,a+b
        y,a = chosen
        assert a <= 4*j
        yield y,a


def compare_optimizer(depth=8):
    rows = 0
    for v in range(1,2*3**(depth+1),2):
        if v % 3 == 0:
            continue
        for j,(y,a) in enumerate(optimize(v,depth)):
            assert wins(y,j,v,a)
            assert list(paths(y,j))[-1] == (v,a)
            rows += 1
    print(f"Direct polynomial optimizer vs inverse recursion: {rows} checks.")


def check(N=2**15,depth=12):
    stats = [0,0,0]
    empty = 0
    pair_rows = 0
    for y in range(5,N,2):
        if y % 3 == 0:
            continue
        p,b = pred(y)
        assert (p > y) == (y % 9 in (1,4,5,7))
        if p < y or odd_step(y)[1] > 4:
            continue
        candidates = prefixes(y)
        empty += int(not candidates)
        directed = [(r,list(paths(z,depth+1))) for r,z in candidates]
        which = 2
        for d,(v,a) in enumerate(paths(y,depth)):
            if not wins(y,d,v,a):
                if which == 2:
                    which = 0
                break
            paired = wins(p,d+1,v,a+b)
            via_prefix = any(path[d+1] == (v,a-r) for r,path in directed)
            assert (not paired) == via_prefix
            pair_rows += 1
            if not paired:
                which = 1
        stats[which] += 1
    assert (2,59) in prefixes(709)
    assert pred(709) == (3781,4)
    assert list(paths(709,3))[-1] == (19,10)
    assert list(paths(59,4))[-1] == (19,8)
    assert wins(709,3,19,10) and wins(59,4,19,8)
    assert not wins(3781,4,19,14)
    print(f"Bound {N} exclusive, odd depth at most {depth} for y.")
    print(f"Eligible y: {sum(stats)}. With no eligible prefix: {empty}.")
    print(f"Comparisons while y wins: {pair_rows}.")
    print(f"First evidence by loss of y: {stats[0]}.")
    print(f"First evidence by prefix while y wins: {stats[1]}.")
    print(f"Neither by this depth: {stats[2]}.")
    print("Checked y=709, z=59, P(y)=3781 and terminal 19.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O.")
    compare_optimizer()
    check()
