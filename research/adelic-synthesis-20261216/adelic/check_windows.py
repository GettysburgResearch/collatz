"""Exact finite regression tests. Uses only Python's standard library."""
from fractions import Fraction as F
from itertools import combinations, product
from math import prod
from random import Random


def val(x, p):
    if not x:
        return 10**8
    x = F(x)
    n, d = x.numerator, x.denominator
    k = 0
    while n % p == 0:
        n //= p
        k += 1
    while d % p == 0:
        d //= p
        k -= 1
    return k


def path(x, n):
    xs, T = [x], [0]
    for _ in range(n):
        y = 3 * xs[-1] + 1
        a = val(y, 2)
        xs.append(y >> a)
        T.append(T[-1] + a)
    return xs, T


def det(a):
    if len(a) == 1:
        return a[0][0]
    return sum((-1)**i * c * det([r[:i] + r[i+1:] for r in a[1:]])
               for i, c in enumerate(a[0]))


def verify_smith(x):
    xs, T = path(x, 2)
    pairs = [(1, 0), (0, 1)] + [(3**i, (1 << T[i]) * v)
                                for i, v in enumerate(xs)]
    m = len(pairs)
    V = [[a**(m-1-i) * b**i for i in range(m)] for a, b in pairs]
    for k in range(1, m+1):
        subsets = list(combinations(range(m), k))
        minors = [det([[V[r][c] for c in C] for r in R])
                  for R in subsets for C in subsets]
        factors = [prod(det([pairs[r], pairs[s]]) for r, s in combinations(R, 2))
                   for R in subsets]
        for p in (2, 3, 5, 7, 11, 13):
            assert min(val(d, p) for d in minors) == min(val(d, p) for d in factors)


def jets(T, r, i, k):
    A = [T[i+s] - T[i] for s in range(k+1)]
    u = [F(3**i, 2**T[i]) * (r[i+s]-r[i]) for s in range(k+1)]
    B = F(3**sum((t-1)*t for t in range(2, k+1)),
          2**sum((k-1-s)*A[s] for s in range(k-1)))
    b = [(-1)**(k+h) * B *
         prod(u[t]-u[s] for s, t in combinations(range(k+1), 2) if h not in (s,t))
         for h in range(k+1)]
    assert all(t.denominator == 1 for t in b)
    moments = [sum(b[s]*r[i+s]**h for s in range(k+1)) for h in range(k+1)]
    assert not any(moments[:-1])
    m = moments[-1]
    assert val(m, 2) == sum(T[i:i+k])
    assert val(m, 3) == -sum(range(i+1, i+k+1))
    C = prod(sum(3**(t-1-v)*2**(T[v]-T[s]) for v in range(s,t))
             for s,t in combinations(range(i,i+k+1),2))
    assert m == F(C*2**val(m,2), 3**(-val(m,3)))
    return b, m


def verify_track(x, n, K, analytic=False):
    xs, T = path(x, n)
    r = [F(xs[i]*2**T[i], 3**i)-x for i in range(n+1)]
    assert all(r[i+1]-r[i] == F(2**T[i], 3**(i+1)) for i in range(n))
    data = {(i,k): jets(T, r, i, k)
            for k in range(1,K+1) for i in range(n-k+1)}
    for j in range(n+1):
        Q = 2**T[j] * 3**(n-j)
        row_error = F(0)
        for k in range(1,K+1):
            intervals = {2:set(), 3:set()}
            block = []
            for i in range(n-k+1):
                if i < j < i+k or T[i+k]-T[i] > 16*k:
                    continue
                b, m = data[i,k]
                w = m*F(3**j,2**T[j])**k
                p, a = (2, T[i+k]-T[i]) if i+k <= j else (3, k)
                B = -val(w,p)
                assert w.denominator == p**B and B >= a
                assert B <= val(Q**k,p)
                digs = set(range(B-a,B))
                assert intervals[p].isdisjoint(digs)
                intervals[p].update(digs)
                block.append((w,p,a,B))
                if analytic:
                    assert min(xs) == x and r[-1] < x
                    # Alternating Taylor bound on g. Amplify all errors at their
                    # actual heights. The sum over rows is bounded uniformly.
                    rem = sum(k*abs(b[s])*(r[i+s]/x)**(k+1) for s in range(k+1))
                    approx = m / x**k
                    row_error += (p**a-1) * (
                        Q**k * (abs(xs[j]**k*approx - w) + xs[j]**k*rem)
                        + sum((Q*xs[j])**h for h in range(1,k)) *
                        (abs(approx) + rem))
            if prod(p**a for _,p,a,_ in block) <= 80:
                choices = list(product(*(range(p**a) for _,p,a,_ in block)))
                cols = [sum((d*w for d,(w,_,_,_) in zip(ds,block)), F())%1
                        for ds in choices]
                assert len(set(cols)) == len(cols)
                fq = []
                for ds in choices:
                    f = 0
                    for p in (2,3):
                        M = p**val(Q**k,p)
                        if M == 1:
                            continue
                        v = sum(d*p**(B-a) for d,(_,q,a,B) in zip(ds,block) if q == p)
                        L = Q**k // M
                        f += L * (pow(L,-1,M)*v % M)
                    fq.append(f % Q**k)
                assert len(set(fq)) == len(fq)
                # A nonconstant character on at least one row digit must vanish
                # upon averaging that digit, for every pair of columns.
                for c, d in combinations(cols, 2):
                    assert any(1 < ((c-d)*pow(p,B-a)*(Q**k//p**val(Q**k,p))).denominator <= p**a
                               for _,p,a,B in block)
        if analytic:
            # 2 pi < 7. For y <= 1/2, exp(y)-1 <= 2y.
            assert 7*row_error <= F(1,2) and x*(14*row_error)**2 < 1


if __name__ == '__main__':
    for x in range(1, 100, 2):
        verify_smith(x)
    rng = Random(27)
    for _ in range(20):
        verify_track(2*rng.randrange(10**9)+1, 8, 6)
    # Construct a high launch with varying halving counts and no descent.
    word = [1,1,2,1,2,1,1,2,2,1]
    n = len(word)
    modulus = 2**(sum(word)+1)
    c = t = 0
    for a in word:
        c = 3*c+2**t
        t += a
    x = 2**900 + ((2**t-c)*pow(3**n,-1,modulus) % modulus)
    assert path(x,n)[1] == [sum(word[:k]) for k in range(n+1)]
    verify_track(x,n,7,True)
    print("50 Smith tests, 20 general tracks and one 7-order analytic bound passed")
