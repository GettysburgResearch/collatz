"""Exact integer and rational checks for HEAT. No cutoff inference."""

from fractions import Fraction
from math import comb


def require(cond):
    if not cond:
        raise ArithmeticError("heat check failed")


def walks():
    cases = 0
    for n in range(13):
        w = [comb(n, i) for i in range(n + 1)]
        for mask in range(2**(n+2)):
            p = sum(w[i] for i in range(n+1) if (mask >> i) & 1)
            q = sum(w[i] for i in range(n+1) if (mask >> (i+1)) & 1)
            require((n+1)*(q-p)**2 <= (p+q)*(2**(n+1)-p-q) <= 4**n)
            cases += 1
    print(cases, "binary walk gradients")


def loads():
    from collections import Counter
    checked = 0
    for i in range(15):
        H = 2**i
        total = 0
        good = {B: Counter() for B in [1, 3, 9, 27]}
        for n in range(H):
            g, y = 1, n
            for _ in range(i):
                if y % 2:
                    g *= 3
                    y = (3*y+1)//2
                else:
                    y //= 2
            c = H*y-g*n
            R = g+c
            require(0 < g <= R)
            total += R
            for B in good:
                if R <= B*H:
                    good[B][g, y] += 1
            checked += 1
        require(4*total == H**2*(4+i))
        for B, counts in good.items():
            for (g, y), N in counts.items():
                require(g*N <= 2*B*H)
    print(checked, "walk loads and inverse-count bounds")


def kernel(n, shift=0):
    return {j+shift: Fraction(comb(n, j), 2**n) for j in range(n+1)}


def add(p, q, sign):
    ans = dict(p)
    for x, w in q.items():
        ans[x] = ans.get(x, 0) + sign*w
    return {x: w for x, w in ans.items() if w}


def multiply(p, q):
    ans = {}
    for x, wx in p.items():
        for y, wy in q.items():
            ans[x+y] = ans.get(x+y, 0) + wx*wy
    return {x: w for x, w in ans.items() if w}


def differences():
    from itertools import product
    checked = 0
    for k in range(1, 5):
        a, r = 4, k-1
        n = k*a+r
        for strides in product([(-3, 1), (-1, -2), (2, 3), (1, -1)], repeat=k):
            direct = {}
            for mask in range(2**k):
                terms = [strides[j] for j in range(k) if (mask >> j) & 1]
                length = n+sum(l for l, q in terms)
                shift = sum(q for l, q in terms)
                direct = add(direct, kernel(length, shift), (-1)**(k-len(terms)))
            factored = kernel(r)
            for l, q in strides:
                piece = add(kernel(a+l, q), kernel(a), -1)
                factored = multiply(factored, piece)
            require(direct == factored)
            checked += 1
    print(checked, "mixed binomial factorizations with signed shifts")


if __name__ == "__main__":
    walks()
    loads()
    differences()
