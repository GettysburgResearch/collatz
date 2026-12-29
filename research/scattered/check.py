"""Exact finite checks for Packing and Sampling. Does not test asymptotics."""
from fractions import Fraction as Q
from itertools import product
from collections import defaultdict
from random import Random


def compose(bits):
    p, c, d = 1, 0, 1
    for bit in bits:
        if bit:
            p, c = 3*p, 3*c+d
        d *= 2
    return Q(p,d), Q(c,d)


def vp(x,p):
    def count(v):
        assert v
        n = 0
        while v % p == 0:
            n += 1
            v //= p
        return n
    return count(x.numerator) - count(x.denominator)


def walk(x, n):
    states, odds, digits, slope = [x],[0],[],[Q(1)]
    for i in range(n):
        b = x % 2
        digits.append(b)
        x = ((1+2*b)*x+b)//2
        states.append(x)
        odds.append(odds[-1]+b)
        slope.append(Q(3**odds[-1], 2**(i+1)))
        assert states[-1]/slope[-1]-states[-2]/slope[-2] == b/(3*slope[-2])
    return states, odds, tuple(digits), slope


def templates():
    count = 0
    for p in range(1,10):
        for bits in product([0,1],repeat=p):
            a,b = compose(bits)
            fixed = b/(1-a)
            assert a*fixed+b == fixed
            for t in range(p):
                A,B = compose(bits*3+bits[:t])
                c,d = compose(bits[:t])
                assert A*fixed+B == c*fixed+d
                count += 1
    return count


def sample(base,n,pieces):
    groups = defaultdict(list)
    for x in range(base,base+512):
        state, j, bits, slope = walk(x,n)
        obs = tuple((j[s],bits[s:e]) for s,e in pieces)
        groups[obs].append((state,j,bits,slope))
    pairs,unequal,mergers = 0,0,0
    for group in groups.values():
        for (x,j,b,r),(y,k,c,t) in zip(group,group[1:]):
            if x[n] == y[n]:
                mergers += 1
                continue
            pairs += 1
            unequal += b != c
            last = 0
            prev = x[0]-y[0]
            for s,e in pieces:
                assert j[s] == k[s] and j[e] == k[e]
                z = (x[s]-y[s])/r[s]
                assert z == (x[e]-y[e])/r[e] != 0
                assert vp(z,2) >= e and vp(z,3) >= -j[s]
                diff = sum((b[h]/r[h]-c[h]/t[h])/3 for h in range(last,s))
                assert z - prev == diff
                assert abs(diff) <= (s-last)/min(r[last:s+1]+t[last:s+1])
                last,prev = e,z
    return pairs,unequal,mergers


def ranks():
    def basis(nums):
        pivots = {}
        ans = []
        for i,w in nums:
            while w:
                j = w.bit_length()
                if j not in pivots:
                    pivots[j]=w
                    ans.append(i)
                    break
                w ^= pivots[j]
        return ans
    rng = Random(940)
    for _ in range(1000):
        m = rng.randrange(1,20)
        dim = rng.randrange(1,m+1)
        vec = [(i,rng.randrange(1,1 << dim)) for i in range(m)]
        s,e = [],[]
        for i in range(m):
            s.append((e[-1] if i else 0)+rng.randrange(10))
            e.append(s[-1]+rng.randrange(1,11))
        left,right = basis(vec),basis(vec[::-1])
        assert len(left) == len(right)
        assert sum(e[i] for i in right)-sum(s[i] for i in left) >= sum(e)-sum(s)


if __name__ == "__main__":
    assert __debug__
    print("rational comparisons",templates())
    totals = [0]*3
    for base in [1,100003,10**100+21]:
        for intervals in [[(1,2),(6,8),(13,14)],[(4,6),(9,11)],[(0,3),(6,8)]]:
            totals = [a+b for a,b in zip(totals,sample(base,intervals[-1][1],intervals))]
    print("unmerged pairs, unequal words, merged pairs",*totals)
    assert min(totals) > 0
    ranks()
    print("1000 rank bounds over the field of two elements")
