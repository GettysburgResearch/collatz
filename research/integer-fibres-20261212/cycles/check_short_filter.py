"""Integer and rational controls for SHORT_FILTER.md, using only Python's standard library."""
from collections import Counter
from fractions import Fraction as F
from itertools import product


def require(z):
    if not z:
        raise ArithmeticError("failed short filter control")


def fold(x):
    c = 1
    while c * x < 512:
        c *= 2
    return c * x, c


def path(x, n=10):
    B = [0]
    Y, C = [], []
    for k in range(n):
        y, c = fold(x)
        Y.append(y)
        C.append(c)
        if k:
            a = 3*Y[k-1] + C[k-1]
            require(a % y == 0)
            z = a//y
            if z not in (2, 4):
                return None
            B.append(B[-1]+z.bit_length()-1)
        x = 3*x+1
        x //= x & -x
        if x > 512:
            return None
    return B, Y, C


def bound(k):
    return (3**k).bit_length()-1


def measurements(v, u):
    B, Y, C = v
    n = len(B)-len(u)
    def get(A, i):
        return sum(w * A[i+k]*2**(B[i+k]-B[i]-bound(k))
                   for k, w in enumerate(u))
    V = [get(C, i) for i in range(n)]
    M = [get(Y, i) for i in range(n+1)]
    tested = 0
    for a in range(n):
        val = 0
        for b in range(a+1, n+1):
            val = 3*val + 2**(B[b-1]-bound(a))*V[b-1]
            raw = 2**(B[b]-bound(a))*M[b]-3**(b-a)*2**(B[a]-bound(a))*M[a]
            require(val == raw)
            m = b-a
            require((val+3**m*2**(B[a]-bound(a))*M[a]) % 2**bound(m) == 0)
            require((val-2**(bound(b)-bound(a))*2**(B[b]-bound(b))*M[b]) % 3**m == 0)
            tested += 1
    return tested


def controls():
    out = 0
    for x in range(1, 512, 2):
        v = path(x)
        if v is not None:
            for u in product(range(4), repeat=3):
                out += measurements(v, u)
    require(out > 100_000)
    print("normalized windows", out)


def sparse():
    comparisons = 0
    for n in range(1, 8):
        bits = [bound(i+1)-bound(i) for i in range(n)]
        den = 2**bound(n)
        table = {}
        for initial in range(-3*den, 3*den):
            x = initial
            code = []
            for b in bits:
                y = (3*x+2**(b-1))//2**b
                code.append(2**b*y-3*x)
                x = y
            z = table.setdefault(tuple(code), initial % den)
            require(initial % den == z)
            comparisons += 1
        require(len(table) == den)
    print("correction comparisons", comparisons)


def ratios():
    # Uniform random functions from three distinct inputs to M points.
    # The pairwise collision bound is 1/M + 1_{d=e}.
    tests = 0
    for M in range(1, 8):
        c = F(1, M)
        for z in product(range(1, 5), repeat=3):
            p = [F(t, sum(z)) for t in z]
            upper = 0
            for vals in product(range(M), repeat=3):
                q = Counter()
                for i, val in enumerate(vals):
                    q[val] += p[i]
                u = sum(p[i]*q[val]/(p[i]+c) for i, val in enumerate(vals))
                v = sum(p[i]*(p[i]+c)/q[val] for i, val in enumerate(vals))
                require(v <= 2)
                upper += u
                tests += 1
            require(upper <= M**3 * 2)
    print("rational ratio checks", tests)


if __name__ == "__main__":
    controls()
    sparse()
    ratios()
