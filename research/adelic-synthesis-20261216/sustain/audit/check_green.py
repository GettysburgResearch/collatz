"""All-integer upper certificate for the -1 Green sum used in MAXIMUM.md.

No floats enter the generation or verification of the inequalities.
"""
from math import isqrt
from fractions import Fraction

H = 65536
M = 27
K = 48
S = 10**9
# Coefficients are tenths. Multiples of three use the exact value one.
C = [0, 348, 54, 0, 83, 202, 0, 322, 108, 0, 331, 85,
     0, 106, 212, 0, 173, 197, 0, 164, 67, 0, 136, 103,
     0, 239, 148]
V = [a*S//10 for a in C]


def ceil_div(num, den):
    return -(-num//den)


def fourth_upper(num, den):
    """A strict upper integer bound on (num/den)**(1/4)."""
    return 1 + isqrt(isqrt(num//den))


def tail():
    # 2/(2**(3/4)-1) < 4.
    return ceil_div(4*max(V), 1 << (3*K//4))


def outer_test():
    margins = []
    for r in range(3*M):
        if not r % 3:
            continue
        bound = S + tail()
        for a in range(1, K+1):
            c, rem = divmod((r << a)+1, 3)
            if rem:
                continue
            coeff = (fourth_upper(V[c % M]**4*((H << a)+1), 3*H)
                     if c % 3 else S)
            bound += ceil_div(coeff, 1 << (a-1))
        assert bound <= V[r % M]
        margins.append(V[r % M]-bound)
    return min(margins)


def row(y):
    """Upper affine row on the finite set, with the loop at 1 omitted."""
    if not y % 3:
        return S, []
    bound, edges = S + tail(), []
    for a in range(1, K+1):
        z, rem = divmod((y << a)+1, 3)
        if rem or (y == 1 and a == 1):
            continue
        d = 1 << (a-1)
        if z <= H:
            edges.append((z, d))
        else:
            val = fourth_upper(V[z % M]**4*z, H) if z % 3 else S
            bound += ceil_div(val, d)
    return bound, edges


def update(row_data, vector):
    b, edges = row_data
    return b + sum(ceil_div(vector[z], d) for z, d in edges)


def lower(depth=13):
    # Follow one doubling cycle backwards, with an extra positive prefix
    # for the omitted far terms. Truncation and rounding both go down.
    prev = [S]
    for _ in range(depth):
        modulus = 3*len(prev)
        length = 2*len(prev)
        values = [0]*modulus
        x, v = pow(2, 63, modulus), 0
        half = pow(2, -1, modulus)
        for j in range(length+64):
            v //= 2
            if x % 3 == 2:
                v += prev[((2*x-1)//3) % len(prev)]
            if j >= 64:
                values[x] = v
            x = half*x % modulus
        prev = values
    answer = prev[-1]
    assert 10000*answer > 14616*S
    print('depth', depth, 'lower bound at -1', Fraction(answer, S))


def verify():
    assert len(C) == M and S % 10 == 0 and K % 4 == 0
    assert 2**K > 3*H and max(V) >= S
    margin = outer_test()
    rows = [None] + [row(y) for y in range(1, H+1)]
    u = [0]*(H+1)
    for _ in range(110):
        u = [0] + [update(r, u) for r in rows[1:]]
    # A slight outward inflation before testing every inequality anew.
    u = [ceil_div(a*1000001, 1000000) if y % 3 else S
         for y, a in enumerate(u)]
    for y in range(1, H+1):
        assert u[y] >= update(rows[y], u)
        if y % 3 and 3*y > 2*H:
            assert H*u[y]**4 <= y*V[y % M]**4
    assert 10**6*u[1] < 1468808*S
    print('outer rows', 2*M, 'minimum margin', Fraction(margin, S))
    print('finite rows', H, 'upper bound at -1', Fraction(u[1], S))


if __name__ == '__main__':
    lower()
    verify()
