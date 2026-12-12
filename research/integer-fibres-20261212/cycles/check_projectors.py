"""Exact finite tests for PROJECTORS.md. No Diophantine estimates here."""
from fractions import Fraction
from math import comb
from random import Random


def check(condition, data):
    if not condition:
        raise ArithmeticError(data)


def floor_clock(t):
    return (3**t).bit_length() - 1


def balanced(r):
    """Return coefficients of the filter in (12), including the last."""
    coeff = []
    w = 1
    f = floor_clock(r)
    for i in range(r):
        v = 1 << (f - floor_clock(i))
        digit = next(u for u in (-1, 0, 1) if (w-u*v) % 3 == 0)
        w = (w-digit*v) // 3
        coeff.append(digit)
    check(abs(w) <= 1+2*r, (r, w))
    coeff.append(w)
    total = sum(u*3**j*(1 << (f-floor_clock(j))) for j, u in enumerate(coeff))
    check(total == 1, (r, total))
    return list(enumerate(coeff))


def column_test(x, filters):
    """Fold finite positive odd segments and check the common clock."""
    a = []
    for _ in range(170):
        y = 3*x[-1]+1
        a.append((y & -y).bit_length()-1)
        x.append(y >> a[-1])
    X, S = max(x), min(x)
    check(S > 1000, S)
    power = [((X-1)//y).bit_length() for y in x]
    c = [1 << g for g in power]
    Y = [z*y for z, y in zip(c, x)]
    check(all(X <= y < 2*X for y in Y), (X, Y))
    b = [v+power[i]-power[i+1] for i, v in enumerate(a)]
    clock = [0]
    for i, v in enumerate(b):
        check(v in (1, 2) and Y[i+1]*(1 << v) == 3*Y[i]+c[i], (v, i))
        clock.append(clock[-1]+v)
    blocks = 0
    for coeff in filters:
        size = max(j for j, _ in coeff)
        dates = len(Y)-size
        M, V = [0]*dates, [0]*dates
        for j, u in coeff:
            Q = 1 << floor_clock(j)
            for i in range(dates):
                extra = clock[i+j]-clock[i]-floor_clock(j)
                check(0 <= extra <= 2, (i, j, extra))
                Z = Y[i+j] << extra
                U = c[i+j] << extra
                delta = abs(Q*Z - 3**j*Y[i])
                check(S*delta <= 4*j*X*Q, (i, j, delta))
                M[i] += u*Z
                V[i] += u*U
        for i in range(dates-1):
            check((M[i+1] << b[i]) == 3*M[i]+V[i], (i, b[i]))
            C, B = 0, 0
            for k in range(i, min(dates-1, i+14)):
                C = 3*C+(V[k] << B)
                B += b[k]
                n = k+1-i
                check((M[k+1] << B) == 3**n*M[i]+C, (i, n))
                known = (-C*pow(3**n, -1, 1 << B)) % (1 << B)
                check(known == M[i] % (1 << B), (i, n, known))
                blocks += 1
    return blocks


def main():
    filters = []
    for r in range(401):
        coeff = balanced(r)
        if r in (1, 7, 17, 38, 73):
            filters.append(coeff)
    diffs = 0
    for h in range(1, 64):
        f = floor_clock(h)
        for d in range(2, 16):
            if d*h > 135 or floor_clock(d*h) != d*f:
                continue
            coeff = [(j*h, (-1)**(d-j)*comb(d, j)) for j in range(d+1)]
            value = sum(u*Fraction(3**j, 1 << floor_clock(j)) for j, u in coeff)
            check(value == (Fraction(3**h, 1 << f)-1)**d, (h, d))
            filters.append(coeff)
            diffs += 1
    rng = Random(9917)
    blocks = sum(column_test([rng.getrandbits(400) | 1], filters) for _ in range(10))
    print("signed filters", 401, "difference filters", diffs, "blocks", blocks)


if __name__ == "__main__":
    main()
