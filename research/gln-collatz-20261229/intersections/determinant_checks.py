"""Exact finite checks accompanying Determinants.md, Python 3.9+.

These test algebra and small examples, not the asymptotic theorems.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import permutations, product
from random import Random


def rank(rows):
    pivots = {}
    for row in rows:
        v = list(map(F,row))
        for k,p in pivots.items():
            c = v[k]
            v = [x-c*y for x,y in zip(v,p)]
        k = next((k for k,x in enumerate(v) if x), None)
        if k is not None:
            pivots[k] = [x/v[k] for x in v]
    return len(pivots)


def basis(rows, order):
    keep = []
    for i in order:
        if rank([rows[k] for k in keep+[i]]) > len(keep):
            keep.append(i)
    return keep


def matmul(A,B):
    return [[sum(x*y for x,y in zip(a,b)) for b in zip(*B)] for a in A]


def det(A):
    out = 0
    for p in permutations(range(len(A))):
        z = 1
        for i,t in enumerate(p):
            z *= A[i][t]*(-1)**sum(t<v for v in p[:i])
        out += z
    return out


def signs(A):
    # Difference of two i.i.d. rows, histogram includes multiplicity.
    return Counter(tuple(x-y for x,y in zip(a,b)) for a in A for b in A)


def detdist(rows, n):
    ans = Counter()
    for picks in product(rows,repeat=n):
        count = 1
        for v in picks:
            count *= rows[v]
        ans[det(picks)] += count
    return ans


def add(A,B):
    C = Counter()
    for v,a in A.items():
        for w,b in B.items():
            C[v+w] += a*b
    return C


def main():
    rng = Random(801)
    tests = 0
    for m in range(2,9):
        for d in range(1,m+1):
            for _ in range(12):
                f = [tuple(rng.randrange(-2,3) for k in range(d)) for i in range(m)]
                f = [x if any(x) else (1,)+(0,)*(d-1) for x in f]
                low = basis(f,range(m))
                high = basis(f,reversed(range(m)))
                dims = rank(f)
                overlap = [rank(f[:j])+rank(f[j:])-dims for j in range(1,m)]
                assert sum(overlap) >= m-dims
                dates = sorted(rng.sample(range(100),m))
                val = sum(dates[j] for j in high)-sum(dates[j] for j in low)
                assert val == sum(c*(t-u) for c,u,t in zip(overlap,dates,dates[1:]))
                tests += 1
    print(tests, "greedy rank identities and overlap inequalities")
    tests = 0
    for m in range(2,5):
        for q in range(2,14):
            for _ in range(6):
                a = [rng.randrange(1,q) for _ in range(m)]
                from math import gcd
                g = gcd(q,*a)
                # Generate vectors in the kernel, via integer syzygies and q/g.
                rows = []
                for i in range(m):
                    row = [0]*m
                    row[i] = (q//g)*rng.randrange(-1,2)
                    for j in range(1,m):
                        b = rng.randrange(-2,3)
                        row[j] += a[0]*b
                        row[0] -= a[j]*b
                    rows.append(row)
                assert all(v[0] % q == 0 for v in matmul(rows,[[x] for x in a]))
                assert det(rows) % (q//g) == 0
                tests += 1
    print(tests,"effective modulus checks")
    # r=1 in the multilinear averaging step, tested by exact counting.
    for m in [2,3]:
        for rows in [[tuple(v[:m]) for v in a] for a in
                     [[(2,3,1),(5,2,2),(4,5,6)],
                      [(1,0,0),(0,1,0),(0,0,1),(1,1,1)]]]:
            vals = detdist(Counter(rows),m)
            A = vals
            for _ in range(m):
                A = add(A,A)
            B = detdist(signs(rows),m)
            assert max(A.values())*sum(B.values()) <= B[0]*sum(A.values())
            print("dimension",m,"rows",len(rows),"maximum sum atom",
                  F(max(A.values()),sum(A.values())),"bound",F(B[0],sum(B.values())))


if __name__ == '__main__':
    main()
