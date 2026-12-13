"""Integer certificate for grouped axis costs."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import lcm

T = (2626, 3215, (1305,), (1639, 1251), (2001, 1523, 1216))
R = (4620, 5746, (1313,), (1661, 1265), (2047, 1559, 1232))
D = {'R': (2, 3, 5, -2, -3, -5), 'T': (-1, 1)}
B = {'R': 8, 'T': 4}
A = {'R': 9, 'T': 3}

def weights(c, j):
    z, v, *rows = T if c == "T" else R
    x = [F(t, 1000) for t in rows[j-2]] if j >= 2 else []
    x += [F(1)]
    if j < 4:
        return [F(z, 1000)] + [a*a*1000/r for a,r in zip(x, rows[j-1])]
    return [F(v,1000)] + x

@lru_cache(None)
def fourth(c, j):
    w = weights(c,j)
    scale = lcm(*(t.denominator for t in w))
    ww = [int(t*scale) for t in w]
    zero = (0,)*j
    single = {zero: ww[0]}
    for axis, d in product(range(j), D[c]):
        single[zero[:axis] + (d,) + zero[axis+1:]] = ww[axis+1]
    curr = {zero:1}
    for _ in range(4):
        other = Counter()
        for x,n in curr.items():
            for y,m in single.items():
                other[tuple(a+b for a,b in zip(x,y))] += n*m
        curr = other
    table = defaultdict(list)
    for x,n in curr.items():
        table[tuple(a%A[c] for a in x)].append((x,n))
    return table, scale**4

@lru_cache(None)
def step(c, v):
    table, denominator = fourth(c,len(v))
    a,b = A[c], B[c]
    lookup = tuple((-b*t)%a for t in v)
    trans = Counter()
    for h,n in table[lookup]:
        trans[tuple(abs((b*t+d)//a) for t,d in zip(v,h))] += n
    return trans, denominator

def energy(block, j):
    carry = {(0,)*j: 1}
    den = 1
    for c in reversed(block):
        nxt = Counter()
        for v,m in carry.items():
            trans,sc = step(c,v)
            for k,n in trans.items():
                nxt[k] += m*n
        carry = nxt
        den *= sc
    return F(sum(carry.values()),den)

def log_up(x, k=10000):
    assert x >= 1
    n = -(-x.numerator//x.denominator)
    h = max(n.bit_length()-30,0)
    return h + F((((n >> h) + 1)**k).bit_length(), k)

def cost(block):
    m = F(1)
    for j,power in enumerate((4,2,1,1),start=1):
        m *= energy(block,j)**power
    l = log_up(m,1000)
    gam = F(1584963,1000000)
    u = block.count("T") + gam*block.count("R")
    return F(13,40)*u + F(7,15*64)*l

LO, HI = F(1584962,1000000), F(1584963,1000000)


def possible(q):
    # Partial translations between consecutive singleton twos.
    lo = [0]
    hi = [0]
    for b in q:
        lo.append(lo[-1] + (5+2*b)*LO - (8+3*b))
        hi.append(hi[-1] + (5+2*b)*HI - (8+3*b))
    return max(lo) - min(hi) < 2*HI-3


def verify():
    assert 2**1584962 < 3**1000000 < 2**1584963
    bound = {3: F(253473,10000), 4: F(265166,10000)}
    choices = Counter()
    for q in product((0,1),repeat=7):
        if possible(q):
            block = ''.join(('RTR','RTRR')[b] for b in q)
            assert cost(block) < bound[sum(q)]
            choices[sum(q)] += 1
    print("Candidate counts by number of sevens:", sorted(choices.items()))
    for g in (LO,HI):
        total = (2*g-3)/7
        long_groups = 8-5*g-3*total
        short_groups = total-long_groups
        assert 0 < long_groups and 0 < short_groups
        rate = (bound[3]*short_groups + bound[4]*long_groups)/g
        print("Upper rate at", g, "=", rate)
        assert rate < F(38997,100000)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify()
