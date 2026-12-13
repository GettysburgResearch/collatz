"""Finite tests for DISTORTION, using cyclic polynomial gcd and direct elimination."""
from itertools import product


def odd_landing(u, n):
    d = 3**n
    a = u if u % 2 else u + d
    for _ in range(n):
        d //= 3
        a += d
        a //= a & -a
    return a


def misses_one(y, n):
    for _ in range(n):
        if y == 1:
            return False
        y = (3*y+1)//2 if y % 2 else y//2
    return y != 1


def gf2_gcd(a, b):
    while b:
        while a.bit_length() >= b.bit_length():
            a ^= b << (a.bit_length()-b.bit_length())
        a, b = b, a
    return a


def binary_rank(w):
    p = int(''.join(str(int(x)) for x in reversed(w)), 2)
    return len(w) + 1 - gf2_gcd((1 << len(w)) | 1, p).bit_length()


def elimination(w, mod):
    # Compute actual row rank independently on the smaller examples.
    rows = {}
    for j in range(len(w)):
        v = list(map(int, w[j:]+w[:j]))
        for i in range(len(v)):
            if v[i] % mod == 0:
                continue
            if i not in rows:
                t = pow(v[i], -1, mod)
                rows[i] = [x*t % mod for x in v]
                break
            v = [(x-v[i]*y) % mod for x, y in zip(v, rows[i])]
    return len(rows)


def rational_rank(w):
    # At each order 3^j, test W(X) and W(-X) at a primitive root.
    rank = 0
    d = 1
    while d <= len(w)//2:
        for eps in (1, -1):
            z = [0]*d
            for j, value in enumerate(w):
                z[j % d] += value*(eps if j % 2 else 1)
            if d == 1:
                rank += z[0] != 0
            elif z != z[:d//3]*3:
                rank += 2*d//3
        d *= 3
    return rank


def check(w):
    period = len(w)
    while period > 2 and w == w[:period//3]*3:
        period //= 3
    b, r = binary_rank(w), rational_rank(w)
    assert period//3 <= min(b, r) and max(b, r) <= period
    if len(w) <= 54:
        assert b == elimination(w, 2)
        # A prime larger than every possible nonzero signed digit difference.
        assert r == elimination(w, 109)
    return period, b, r


def main():
    for h in (2, 6):
        for w in product((0, 1), repeat=h):
            check(w)
    print('n mark ones least-period binary-rank rational-rank')
    for n in range(1, 11):
        d = 3**n
        ys = [odd_landing(pow(2, j, d), n) for j in range(2*d//3)]
        for mark, w in [('one', [y == 1 for y in ys]),
                        ('miss', [misses_one(y, n) for y in ys])]:
            print(n, mark, sum(w), *check(w))


if __name__ == '__main__':
    main()
