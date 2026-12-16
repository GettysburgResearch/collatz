"""Finite algebra and exponent tests for OVERLAP.md, no asymptotic inference."""
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd, prod
from random import Random


def tuples(r, d):
    if r == 1:
        yield (d,)
        return
    for j in range(d+1):
        for tail in tuples(r-1,d-j):
            yield (j,)+tail


def monomial(x, a):
    return prod(y**k for y,k in zip(x,a))


def basis(a):
    r = len(a)
    terms = {(0,)*r: 1}
    for i, degree in enumerate(a):
        for _ in range(degree):
            new = {}
            for old, m in terms.items():
                for j, sign in ([(i,1),(i-1,-1)] if i else [(0,1)]):
                    b = list(old)
                    b[j] += 1
                    b = tuple(b)
                    new[b] = new.get(b,0) + sign*m
            terms = new
    return terms


def remove_columns(matrix, forbidden, order):
    pivots, kept = {}, []
    for i in order:
        row = list(map(F,matrix[i]))
        for j, previous in pivots.items():
            if row[j]:
                row = [a-row[j]*b for a,b in zip(row, previous)]
        j = next((j for j in forbidden if row[j]),None)
        if j is None:
            kept.append((i,row))
        else:
            pivots[j] = [v/row[j] for v in row]
    assert len(pivots) == len(forbidden)
    assert len(kept) == len(matrix)-len(forbidden)
    for _,row in kept:
        assert any(row) and all(not row[j] for j in forbidden)
    return kept


def trial(r, d, rng, exhaustive):
    x = [rng.randrange(1<<15,1<<19) | 1]
    g = [F(1)]
    while len([v for v in x if v%2]) < 2*r:
        bit = x[-1]%2
        x.append((3**bit*x[-1]+bit)//2)
        g.append(g[-1]*F(3**bit,2))
    s = sorted(rng.sample([t for t,v in enumerate(x) if v%2],r))
    Y = [x[t] for t in s]
    G = [g[t] for t in s]
    H = [v/w for v,w in zip(Y,G)]
    A = [H[0]]+[1/min(g[s[j-1]:s[j]+1]) for j in range(1,r)]
    B = prod(A)*prod(G)
    assert B == Y[0]*prod(G[j]*A[j] for j in range(1,r))

    labels = list(tuples(r,d))
    matrix = [[row.get(a,0) for a in labels] for row in map(basis,labels)]
    n = len(labels)
    real = [monomial(A,b) for b in labels]
    finite = [monomial(G,b) for b in labels]
    assert prod(real)*prod(finite) == B**(d*n//r)
    for i,row in enumerate(matrix):
        for j,v in enumerate(row):
            if v:
                assert real[i]*finite[j] >= 1
    order = sorted(range(n),key=real.__getitem__)
    pairs = 0
    masks = range(1,2**n) if exhaustive else (rng.randrange(1,2**n) for _ in range(25))
    for mask in masks:
        forbidden = [i for i in range(n) if not (mask>>i)&1]
        kept = remove_columns(matrix,forbidden,order)
        assert prod(real[i] for i,_ in kept)*prod(
            finite[j] for j in range(n) if j not in forbidden) <= B**(d*n//r)
        pairs += 1
    return pairs


def check_layers():
    rng = Random(123)
    count = 0
    for r,d in [(2,6),(3,9),(4,8),(5,6)]:
        powers = list(tuples(r,d))
        for _ in range(8):
            xs = [rng.choice((5,7,11,13,17))*5**rng.randrange(5)*7**rng.randrange(4)
                  for j in range(r)]
            for threshold in [F(1,4),F(1,2),F(3,5)]:
                selected = [a for a in powers if
                            all(t*r*r>=threshold*d*j for j,t in enumerate(sorted(a)))]
                if not selected:
                    continue
                common = gcd(*(monomial(xs,a) for a in selected))
                pair_product = prod(gcd(x,y) for x,y in combinations(xs,2))
                assert common**(threshold.denominator*r*r) >= (
                    pair_product**(threshold.numerator*d))
                count += 1
    return count


def parking():
    count = 0
    for r in range(2,7):
        for k in range(r+1):
            actual = sum(all(t>=j for j,t in enumerate(sorted(w)))
                         for w in product(range(r),repeat=k))
            assert actual*(r+1) == (r+1-k)*(r+1)**k
            count += r**k
    return count


if __name__ == "__main__":
    rng = Random(59151)
    number = sum(trial(r,d,rng,True) for r,d in [(2,4),(3,2),(3,3)])
    number += sum(trial(4,3,rng,False) for _ in range(3))
    print(f"Checked {number} deletion sets, {check_layers()} gcd-layer bounds, "
          f"and {parking()} ordered bin assignments.")
