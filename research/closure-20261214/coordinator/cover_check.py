"""Finite checks of COVER and FOREST. No unproved ray law is used.

Check the equal-count residue groups, the substitution after stripping
halvings, and the exact path identity beneath the capped telescope.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from math import comb, prod

def shortcut(x):
    return (3*x+1)//2 if x & 1 else x//2

def prefix(x, d):
    q = 0
    for _ in range(d):
        q += x & 1
        x = shortcut(x)
    return x, q

@lru_cache(None)
def groups(d):
    M = 1 << d
    maximum, data = {}, []
    for x in range(M):
        y, q = prefix(x, d)
        a, r = divmod(y, 3**q)
        base = x - a*M
        key = (q, r)
        maximum[key] = max(base, maximum.get(key, base))
        data.append((base, key))
    assert len(maximum) <= sum(min(comb(d,q), 3**q) for q in range(d+1))
    out = tuple(maximum[key]-base for base, key in data)
    assert 0 <= min(out) <= max(out) < M
    assert sum(v == 0 for v in out) == len(maximum)
    for x, v in enumerate(out):
        for lift in (-M, 0, 2*M):
            assert prefix(x+lift, d) == prefix(x+lift+v, d)
    return out

def stop(x, D):
    v, q, t = x, 0, 0
    while v not in D:
        q += v & 1
        v = shortcut(v)
        t += 1
        assert t < 5000
    h = F(3**q, (1 << t)*v)
    return (v,q), t, h, 1-h*x

def substitutions(D, X, m, costs):
    assert X >= 2**m
    for x in range(X+1, 2*X, 2):
        label, t, h, R = stop(x,D)
        if t < m or label[1] == 0:
            continue
        for d in range(m//2+1):
            L = 1 << d
            star = x+groups(d)[x%L]
            v = star+(star&1)
            assert 1 <= v-x <= L
            if min(stop(k,D)[1] for k in {star,v}) < m:
                costs["early"] += 1
                continue
            assert stop(star,D)[:3] == (label,t,h)
            if prefix(star,m) != prefix(v,m):
                costs["miss"] += 1
                continue
            e = (v & -v).bit_length()-1
            assert v >> e <= x
            label2, t2, hh, RR = stop(v >> e,D)
            assert label2 == label and t2+e == t and hh == h*(1 << e)
            assert RR == R-h*(v-x) and RR+L*hh >= R+L*h
            costs["strip" if v == star else "pair"] += 1

def telescope(x, D):
    path = []
    y = x
    while y not in D:
        path.append(y)
        y = 3*y+1
        y //= y & -y
    H, R = F(1,y), F(0)
    levels = []
    for v in reversed(path):
        p = (3*v+1) & -(3*v+1)
        H *= F(3,p)
        R += H/3
        assert R == 1-H*v
        levels.append((H,R,p))
    assert stop(x,D)[2:] == (H,R)
    for scale in (1, 17, 113):
        u = R+(1-R)/(1 << scale)
        ratios = [1+h/(3*(u-r)) for h,r,_ in levels]
        assert prod(ratios) == u/(u-R)
        assert all(r < tail[2] for r,tail in zip(ratios, levels[1:]))

if __name__ == "__main__":
    for d in range(15):
        groups(d)
    counts = Counter()
    for terminals in ({1}, {1,5,17,21,59,85,135,143,325,2331}):
        for b in range(7,14):
            substitutions(terminals,1 << b, b-1, counts)
        for x in range(1,1200,2):
            telescope(x,terminals)
    assert all(counts[k] for k in ("pair","strip","miss","early"))
    print("Checked groups through 14, two stopping sets, three scales. Cases", dict(counts))
