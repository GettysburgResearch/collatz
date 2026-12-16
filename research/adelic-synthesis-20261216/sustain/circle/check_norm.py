"""Exact multiplication matrices and finite analytic checks for NORM.md."""

from cmath import exp as cexp
from fractions import Fraction as F
from itertools import product
from math import cos, exp, gcd, isclose, log, pi, prod
from random import Random


def determinant(A):
    """Exact fraction-free Bareiss algorithm with row pivoting."""
    a = [list(row) for row in A]
    previous, sign = 1, 1
    for k in range(len(a)-1):
        if not a[k][k]:
            j = next(j for j in range(k+1, len(a)) if a[j][k])
            a[k], a[j] = a[j], a[k]
            sign = -sign
        pivot = a[k][k]
        for i in range(k+1, len(a)):
            for j in range(k+1, len(a)):
                a[i][j], rem = divmod(a[i][j]*pivot-a[i][k]*a[k][j], previous)
                assert not rem
        previous = pivot
    return sign*a[-1][-1]


def cut_and_norm(u):
    M, n = len(u), sum(u)
    g = gcd(M, n)
    D = M//g
    J = [D*sum(u[:t])-(n//g)*t for t in range(M)]
    t0 = J.index(min(J))
    u = u[t0:]+u[:t0]
    J = [D*sum(u[:t])-(n//g)*t for t in range(M)]
    assert min(J) == 0
    mat = [[0]*D for _ in range(D)]
    for j in range(D):
        for a in J:
            q, i = divmod(a+j, D)
            mat[i][j] += 3**q
    norm = determinant(mat)
    assert norm
    b = [3**(a/D) for a in J]
    values = [sum(y*cexp(-2j*pi*(k*t%M)/M) for t, y in enumerate(b))
              for k in range(0, M, g)]
    assert abs(prod(values)-norm) <= 1e-7*abs(norm)
    if 0 < n and 2**M > 3**n:
        c = sum(a*2**t*3**sum(u[t+1:]) for t, a in enumerate(u))
        x = [F(c, 2**M-3**n)]
        for a in u:
            x.append((3**a*x[-1]+a)/2)
        assert x[-1] == x[0]
        Delta = M*log(2)-n*log(3)
        correction = [log(1+a/(3*y)) for a, y in zip(u, x)]
        d = [exp(t*Delta/M-sum(correction[:t])) for t in range(M+1)]
        assert all(isclose(z, float(y/x[0])*w, abs_tol=1e-10)
                   for y, w, z in zip(x, d, b))
        assert sum((v-w)**2 for v, w in zip(d, d[1:])) <= exp(2*Delta)*Delta/(3*float(min(x)))


def distance_check(M, s, rng):
    S = {0, *rng.sample(range(1, M), s)}
    S |= {-k%M for k in S}
    x = [1+sum(cos(2*pi*k*t/M) for k in S)/(2*len(S)) for t in range(M)]
    d = [1+rng.random()/4 for _ in range(M)]
    roots = [cexp(-2j*pi*k/M) for k in range(M)]

    def energy(word):
        return [abs(sum(v*roots[k*t%M] for t, v in enumerate(word)))**2 for k in range(M)]

    F2 = energy([y*z for y, z in zip(x, d)])
    G2 = energy(d)
    length = [min(k, M-k) for k in range(M)]
    dist = [min(length[(k-f)%M] for f in S) for k in range(M)]
    for L in range(max(dist)+1):
        lhs = sum(w for w, a in zip(F2, dist) if a > L)
        rhs = max(x)**2 * sum(w for w, a in zip(G2, length) if a > L)
        assert lhs <= rhs+1e-10
    lhs = sum(w*a*a for w, a in zip(F2, dist))
    rhs = max(x)**2 * sum(w*a*a for w, a in zip(G2, length))
    assert lhs <= rhs+1e-10
    r = len(S)
    for g in range(1, M+1):
        if M%g:
            continue
        D = M//g
        common = len(S & set(range(0, M, g)))
        cost = sum(max(0, log(M/(r*a))) for a in dist[::g] if a)
        assert cost <= (r-common)*log(M/r)+2*D+1e-12


if __name__ == "__main__":
    count = 0
    for M in range(1, 11):
        for u in product((0, 1), repeat=M):
            cut_and_norm(u)
            count += 1
    print(count, "exact nonzero field norms and numerical subgrid products checked")
    rng = Random(244)
    for M in range(6, 96):
        for s in (1, 2, M//4):
            distance_check(M, s, rng)
    print(270, "sparse spectra and distance costs checked")
