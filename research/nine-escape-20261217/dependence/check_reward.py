"""Finite exact checks for the companion growth threshold in REWARD.md."""
from fractions import Fraction
from itertools import product


def check(ok, data):
    if not ok:
        raise ArithmeticError(data)


def u2(d):
    return {3: Fraction(9, 8), 5: Fraction(50, 49)}.get(d, Fraction(1))


def step_list(d):
    for e in [-1, 0, 1]:
        t = 3 * d + e
        a = 0
        while t % 2 == 0:
            t //= 2
            a += 1
            yield (d, t, e, a)


def good(s):
    d, t, e, _ = s
    return ((d == 3 and e == -1 and t in [1, 2, 4])
            or (e == 0 and t == 3)
            or (d, t, e) in [(5, 7, -1), (7, 5, -1)])


def check_steps():
    tested, tight, triples = 0, 0, 0
    for d in range(1, 20001):
        for s in step_list(d):
            _, t, e, a = s
            val = Fraction(9, 8) * u2(d) / u2(t) * Fraction(3 * d + e, 3 * d)**2
            tested += 1
            if d == 1:
                check(val >= Fraction(1, 2), s)
            elif good(s):
                check(val == 1, s)
                tight += 1
                if min(d, t) >= 4:
                    check((d, t, a) in [(5, 7, 1), (7, 5, 2)], s)
                if min(d, t) < 3:
                    continue
                for b in step_list(t):
                    if not good(b) or b[1] < 3:
                        continue
                    for c in step_list(b[1]):
                        if not good(c) or c[1] < 3:
                            continue
                        check((b[3], c[3]) in [(1, 2), (2, 1)], (s, b, c))
                        triples += 1
            else:
                check(val >= Fraction(101, 100)**2, s)
    return dict(steps=tested, tight=tight, triples=triples)


def v2(n):
    return (n & -n).bit_length() - 1


def check_pairs():
    accepted = 0
    for z in range(3, 100003):
        x = 2 * z - 5
        a = v2(3 * x + 1)
        y = (3 * x + 1) >> a
        b = v2(3 * y + 1)
        t = (3 * y + 1) >> b
        check(((a, b) in [(1, 2), (2, 1)]) == (z % 8 in [0, 7]), z)
        if z % 8 in [0, 7]:
            accepted += 1
            check(8 * ((t + 5) // 2) == 9 * z + int(a == 2), z)
    words = 0
    for r in range(1, 14):
        m = 8**r
        inv = pow(9**r, -1, m)
        for bits in product([0, 1], repeat=r):
            d = sum(c * 8**j * 9**(r - 1 - j) for j, c in enumerate(bits))
            z = -d * inv % m + m
            x = 2 * z - 5
            state = 3
            for bit in bits:
                a, b = 1 + bit, 2 - bit
                e = 4 if bit == 0 else 2
                check((state, e, -1, a) in step_list(state), (state, a))
                check((e, state, 0, b) in step_list(e), (e, b))
                for c in [a, b]:
                    check(v2(3 * x + 1) == c, (x, c))
                    x = (3 * x + 1) >> c
                check((9 * z + bit) % 8 == 0, z)
                z = (9 * z + bit) // 8
                check(x == 2 * z - 5, (x, z))
            words += 1
    return dict(pairs=accepted, words=words)


if __name__ == '__main__':
    print(check_steps(), check_pairs())
