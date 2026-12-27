"""Exact finite checks for SparseRows.md."""
from fractions import Fraction as F
from random import Random


def require(test):
    if not test:
        raise AssertionError("sparse row identity")


def signed(n):
    sign = 1 if n > 0 else -1
    n = abs(n)
    m = n ^ (n << 1)
    support = []
    while m:
        i = (m & -m).bit_length()-1
        support.append((i, sign*(1-2*((n >> i) & 1))))
        m &= m-1
    require(value(support) == sign*n)
    return support


def value(rows):
    return sum(s << j for j, s in rows)


def groups(rows, T):
    out = []
    for j, s in rows:
        if not out or j-out[-1][-1][0] >= 4*T:
            out.append([])
        out[-1].append((j, s))
    return out


def check():
    require(3**50 > 2**79)
    x = F(109051, 100000)
    require(x**8 > 2 and F(122,100)*x**3/(2-x) < F(174,100))
    require((F(99,100)-F(5,8)/F(122,100)**4)**2 > F(1,2))
    rng = Random(785)
    propagated = refinements = 0
    for _ in range(600):
        T = 1 << rng.randrange(3, 8)
        n = sum(rng.randrange(1, 1 << T) << (i*8*T) for i in range(1, 6))
        if rng.randrange(2):
            n = -n
        a = groups(signed(n), T)
        k = len(a)
        q = rng.randrange(T//2, T)
        b = signed(n*3**q)
        for i, chunk in enumerate(a):
            lower = chunk[0][0]
            upper = a[i+1][0][0] if i+1 < k else b[-1][0]+1
            nxt = [(j,s) for j,s in b if lower <= j < upper]
            require(value(nxt) == 3**q * value(chunk))
            require(nxt[0][0] == lower and 100*(nxt[-1][0]-lower) > 79*T)
            if i+1 < k:
                require(upper-nxt[-1][0] >= T)
            propagated += 1
    # Build abstract lists covering a wide range of gap sizes, with
    # sparse supports satisfying the scale assumption used for refinement.
    for _ in range(800):
        T = 1 << rng.randrange(12, 22)
        k = rng.randrange(1, 10)
        points = set()
        for i in range(k):
            points.update([i*4*T, i*4*T+T])
            points.update(i*4*T+rng.randrange(T) for _ in range(rng.randrange(5)))
        b = [(j, 1) for j in sorted(points)]
        require(T*k >= 512*len(b))
        require(any((100*len(groups(b, s)))**8*s >= (122*k)**8*T
                    for s in (1 << j for j in range(T.bit_length()-3))))
        refinements += 1
    print(f"{propagated} propagated groups, {refinements} refinements")


if __name__ == '__main__':
    check()
