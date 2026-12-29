"""Exact small examples for UniformTrit. No empirical test of the limit."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import product


def path(g, digits):
    k = len(g)
    D = 2**sum(g)-3**k
    y0 = Q(sum(2**sum(g[:i])*3**(k-1-i)*b for i,b in enumerate(digits)), D)
    y = [y0]
    for a,b in zip(g,digits):
        y.append((3*y[-1]+b)/2**a)
    assert y[0] == y[-1]
    return y


def trial(g):
    l = len(g)//2
    assert len(g) == 2*l
    x = path(g, [1]*len(g))
    M = min(x)
    by_frac = defaultdict(list)
    tested = 0
    for b in product(range(3), repeat=len(g)):
        y = path(g,b)
        v = M*(y[0]/x[0]-1)
        for j in range(l):
            v = (3*x[j]*v+M*(b[j]-1))/(3*x[j]+1)
        assert v == M*(y[l]/x[l]-1)
        by_frac[y[0]%1].append((y,b))

    for members in by_frac.values():
        f = [v%1 for v in members[0][0]]
        c = [2**a*f[j+1]-3*f[j] for j,a in enumerate(g)]
        assert all(z.denominator == 1 for z in c)
        c = list(map(int,c))

        def back(v, stop=l):
            out = []
            for j in reversed(range(stop,len(g))):
                v, b = divmod((v << g[j])+c[j],3)
                out.append(b)
            return v, tuple(reversed(out))

        charged = set()
        for y, b in members:
            assert f == [v%1 for v in y]
            v = int(y[-1])
            assert back(v,0) == (int(y[0]), b)
            while back(v+1)[0] == int(y[l]):
                v += 1
            assert v not in charged
            charged.add(v)
            assert back(v,0)[1][:l] == b[:l]
        seen = set()
        bins = Counter()
        for v in range(-17,3**(2*l)-17):
            _, word = back(v,0)
            seen.add(word)
            alive = back(v+1)[0] > back(v)[0]
            if alive:
                bins[word[:l]] += 1
            tested += 1
        assert len(seen) == 3**(2*l)
        assert len(bins) == 3**l and len(set(bins.values())) == 1
    return len(by_frac), tested


if __name__ == "__main__":
    trials = [(1,3), (2,2), (1,2,1,3), (2,1,2,2),
              (2,1,2,1,2,2), (1,1,1,2,2,3)]
    print("Classes and inputs", tuple(map(sum,zip(*(trial(g) for g in trials)))))
