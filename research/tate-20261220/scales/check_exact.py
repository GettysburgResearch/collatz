"""Finite tests for the changes of coordinates and the moving dictionary.
Only the Python standard library is needed. All matrix operations are exact.
"""

from fractions import Fraction as F
from itertools import combinations, product
from math import factorial, gcd, prod
from random import Random


def det(rows):
    if not rows:
        return 1
    return sum((-1)**j * x * det([r[:j]+r[j+1:] for r in rows[1:]])
               for j, x in enumerate(rows[0]) if x)


def minor(cols, I, J):
    return det([[cols[j][i] for j in J] for i in I])


def v2(x):
    assert x
    return (x & -x).bit_length()-1


def linear(c, cols):
    return [sum(a * b for a, b in zip(c, row)) for row in zip(*cols)]


def elementary(rng, d):
    # Congruence lattice basis with additional integer column operations.
    n = 40
    t = [0] + sorted(rng.sample(range(1, n-5), d-1))
    b = sorted((rng.randrange(3, 21) for _ in range(d)), reverse=True)
    u = [2**s * 3**p for s, p in zip(t, b)]
    z = [[2**n] + [0]*(d-1)]
    for i in range(1, d):
        c = (-u[i]*pow(u[0], -1, 2**n)) % 2**n
        z.append([c]+[int(i==j) for j in range(1,d)])
    for _ in range(2*d):
        i, j = rng.sample(range(d), 2)
        z[i] = linear([1, rng.choice([-2,-1,1,2])], [z[i], z[j]])
    assert abs(det(z)) == 2**n
    X = [[a*m for a, m in zip(col,u)] for col in z]
    Y = [sum(col) for col in X]
    assert all(y % 2**n == 0 for y in Y)
    A = [Y]+[list(row) for row in list(zip(*z))[1:]]
    c = [(-1)**j*det([r[:j]+r[j+1:] for r in A[1:]]) for j in range(d)]
    w = linear(c, z)
    assert not any(w[1:]) and w[0]*u[0] == det(A) != 0
    B = max(abs(x) for col in z for x in col[1:])
    assert abs(w[0]) <= factorial(d)*max(abs(v[0]) for v in z)*B**(d-1)
    return n, t, b, u, z, X


def wedge(data, k):
    n, t, b, u, z, X = data
    d = len(z)
    r = d-k
    Is = list(combinations(range(d), r))
    N = len(Is)
    a = 24
    sizes = [max(F(abs(v[0]), 2**a), *map(abs,v[1:])) for v in z]
    ind = sorted(range(d), key=sizes.__getitem__)
    keys = sorted(Is, key=lambda J: (prod(sizes[i] for i in J),
                                    sum(ind.index(i) for i in J)))
    nus = [prod(sizes[j] for j in J) for J in keys]
    cols = [[minor(X,I,J) for I in Is] for J in keys]
    normal = [(-1)**(sum(I)-r*(r-1)//2) *
              minor(X,[i for i in range(d) if i not in I],ind[:k]) for I in Is]
    g = gcd(*normal)
    assert g
    normal = [x//g for x in normal]
    scale = [prod(u[i]*(2**a if not i else 1) for i in I) for I in Is]
    ans, reduced, piv = [], [], []
    for j, col in enumerate(cols):
        p = [F(x,h) for x,h in zip(col,scale)]
        coefficients = []
        for i, f in zip(piv,reduced):
            alpha = p[i]/f[i]
            coefficients.append(alpha)
            p = linear([1,-alpha],[p,f])
        row = max(range(N),key=lambda i:abs(p[i]))
        assert p[row] and row not in piv
        piv.append(row)
        reduced.append(p)
        orig = col
        for q in range(j-1,-1,-1):
            s = round(coefficients[q])
            orig = linear([1,-s],[orig,cols[q]])
            # Recompute all residual coefficients independently.
            y = [F(x,h) for x,h in zip(orig,scale)]
            for l,(i,f) in enumerate(zip(piv[:j],reduced[:j])):
                coefficients[l] = y[i]/f[i]
                y = linear([1,-coefficients[l]],[y,f])
            assert abs(coefficients[q]) <= F(1,2)
        assert (sum(a*b for a,b in zip(orig,normal))==0) == (j<N-1)
        ans.append(orig)
    changed = [[int(i==l or i==0) for l in range(d)] for i in range(d)]
    M = [[minor(list(zip(*changed)), I,J) for J in Is] for I in Is]
    assert max(abs(x) for row in M for x in row) == 1
    for x in ans[:-1]:
        for h,(I,row) in enumerate(zip(Is,M)):
            assert x[h] % 3**sum(b[i] for i in I) == 0
            assert sum(a*c for a,c in zip(x,row)) % 2**sum(t[i] if i else n for i in I) == 0
            assert abs(x[h]) <= scale[h]*nus[min(piv.index(h),N-2)]*2**N*N*factorial(r)
    # Cancel a common factor from all minors before checking a replacement.
    hits = 0
    for I in combinations(range(1,d),k):
        sub = [[X[l][j] for l in ind[:k]] for j in I]
        p = det(sub)
        if not p:
            continue
        for j in range(k):
            q = det(sub[:j]+[[sum(X[l]) for l in ind[:k]]]+sub[j+1:])
            if q:
                delta = n+sum(t[i] for i in I)-t[I[j]]-v2(p)
                assert q%g == 0 and v2(q//g) >= delta
                assert abs(q//g) <= d * max(map(abs,normal))
                hits += 1
    return hits


def dictionary():
    # Every cut of the genuine 1,2 cycle into lengths 1,2,3,4.
    # Check the finite state formula of Dictionary §4 for varying weights
    # using the homogeneous identity A = z * exit - entry on each block.
    count = 0
    for lengths in product(range(1,5), repeat=6):
        x, Z, w, terms = 1, F(1), 0, {0: F(1)}
        for n in lengths:
            a, q, c = x, 0, 0
            for j in range(n):
                d = x % 2
                c = (1+2*d)*c + d*2**j
                q += d
                x = (3*x+1)//2 if d else x//2
            z = F(2**n,3**q)
            assert F(c,3**q) == z*x - a
            terms[w] -= Z*a
            Z *= z
            w += n
            terms[w] = Z*x
            assert all(not t for v,t in terms.items() if v < w)
            assert sum(terms.values())/Z == x
            count += 1
    return count


def main():
    rng = Random(91773)
    cases = hits = 0
    for d in range(2,6):
        for _ in range(8):
            data = elementary(rng,d)
            for k in range(1,d):
                hits += wedge(data,k)
                cases += 1
    assert hits > 0
    print(f"wedge systems {cases}, nonzero replacements {hits}, boundary identities {dictionary()}")


if __name__ == "__main__":
    main()
