"""Exact signed and positive tests and marker spacings for Gap.md."""

from fractions import Fraction as F
from functools import lru_cache

from check_five import M as CUTOFF
from check_weights import moving, order, require, step


@lru_cache(maxsize=None)
def signed(Q, w):
    """Does Q reach 1 under the signed map using exactly w even steps?"""
    for _ in range(5000):
        if Q == 1 or w < 0:
            return Q == 1 and w == 0
        if Q % 2:
            Q = (3 * Q - 1) // 2
        else:
            Q //= 2
            w -= 1
    raise ArithmeticError('signed iteration guard')


def profile(t, k, H, r, x, s):
    require(x > 1 and s >= r)
    p = s**2 * F(3**H, 3**order(2 * x + 1))
    if not k:
        require(p >= (F(64, 27) if H == 3 else F(4, 3)))
    elif p < F(9, 4) * r**2:
        R = s**2 * moving(x) * 3**(2 * k + 1)
        require(R > 1 and (p > 1 or R >= F(64, 9)))


def certificate(t, k, spacing):
    H = order(2 * t + 1)
    if k:
        require(t == 3**(2 * k + 1) - 5 and H == 2)
        r = F(8, 9)**k
        limit = 8 * (t + 1) + 5
        require(moving(t) == F(1, 3**(2 * k + 1)))
    else:
        require((t, H) in ((13, 3), (40, 4)))
        r = F(2**(H + 1), 3**H)
        limit = (t + 1)**2
        require(moving(t) == F(1, 9))
    signed_count = 0
    for w in range((t + 1).bit_length()):
        for d in range(w + 1):
            s = 2**(w - d) * 3**d
            if s > t + 1:
                continue
            for Q in range(1, 2**w + 1):
                if (2 * Q - 1) % 3**d or not signed(Q, w):
                    continue
                if (Q, w, d) == (1, 0, 0):
                    continue
                x = s * (t + 1) - Q
                profile(t, k, H, r, x, F(s))
                signed_count += 1
    positive_count = 0
    for x in range(2, limit + 1):
        z, J, q = x, 0, 0
        while z != 1:
            require(J < 5000)
            if z >= t and q:
                E = z.bit_length() - t.bit_length()
                Q = (t + 1) * 2**E - z
                if 1 <= Q <= 2**E and Q % 2 and signed(Q, E):
                    profile(t, k, H, r, x, F(2**(E + J), 3**q))
                    positive_count += 1
            q += z % 2
            z = step(z)
            J += 1

    # Necessary inequalities for two marker visits d odd inputs apart.
    M = CUTOFF
    require(M == 2**22)
    for d in range(1, spacing):
        a = 3**d
        b = a.bit_length() - 1
        require(t * a > (t + 1) * 2**b)
        require((t + 1) * a * (3 * M + 1)**d < t * 2**(b + 1) * (3 * M)**d)
    # Every target in a marker interval [t*2^E,(t+1)*2^E) uses that E
    # from its binary length. The last integral uses log(2) < 7/10.
    L = r * (t + 1)
    b = 0
    while 2**b * L < M - 1:
        b += 1
    tail = L**2 / (2 * (M - 1)) * (55 + 19 * F(7, 10) * b)
    cost = (tail + F(800 * (t + 1), M)) / spacing
    require(cost < F(1, 10))
    print('Center', t, 'signed and positive tests', signed_count, positive_count,
          'spacing', spacing, 'log exponent', b,
          'cost under', f'{int(10000 * cost) + 1}/10000')


if __name__ == '__main__':
    for center, k, distance in ((13, 0, 5), (40, 0, 12), (22, 1, 12),
                                (238, 2, 53), (2182, 3, 665)):
        certificate(center, k, distance)
