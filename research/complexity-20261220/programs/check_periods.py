"""Bounded checks for the proposed period packing, switching and averaging."""

from collections import Counter
from itertools import product
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'descent'))
from check_collatz_descent import A, B, D, R, G, W, T

C = tuple(B * w - A * r for w, r in zip(W, R))
assert all(3 * (B - A) < 2 * c < 5 * (B - A) for c in C)
assert C[0] * (B**2 - A**2) > 2 * B**3
assert len({(r + i) % B for r in R for i in D}) == 15


def encode(word):
    q = 1 << (2 * (len(word) + 8) - 1).bit_length()
    padded = [0] * q
    padded[:3] = [1] * 3
    padded[3:3 + len(word)] = word
    padded[q // 2:q // 2 + 5] = [2] * 5
    den = B**q - A**q
    num = sum(A**(q - 1 - j) * B**j * C[g] for j, g in enumerate(padded))
    assert num.bit_length() == 59 * q + 2
    return padded, num, den


def orbit(word):
    gs, num, den = encode(word)
    q = len(gs)
    cur = num
    powers = 0
    for j, g in enumerate(gs):
        u = pow(A**q, -1, B**j)
        b_inv = (1 + u * den) // B**j
        assert B**j * b_inv % den == 1
        n_j = num * pow(A, j, den) * b_inv % den
        n_j += den if 2 * n_j > den else 2 * den
        assert n_j * pow(den, -1, B) % B == R[g]
    i = 0
    for lap in range(1, 6):
        for j, g in enumerate(gs):
            assert cur * pow(den, -1, B) % B == (R[g] + D[i]) % B
            i = G[g][i]
            count = 0
            for _ in range(59):
                count += cur & 1
                cur = (3 * cur + den) // 2 if cur & 1 else cur // 2
                powers += 1
                if cur == num:
                    assert i == 0 and powers == 59 * q * lap
            assert count == 34
        assert cur == num + den * D[i]
        if i == 0:
            return lap
    raise AssertionError('label did not return')


def check_small_pair():
    def step(d, c, x):
        y = (x + c) % 2
        j = d + y - x
        if j < 0:
            assert d == 0 and x == 1 and y == 0
            return 1, (1 - 3 * c) // 2
        return j, (3**y * c + y - 3**j * x) // 2

    for d0 in range(1, 18):
        for c0 in range(-75, 76):
            d, c = d0, c0
            while d:
                d, c = step(d, c, int(c == 0 or (c % 2 and (d, c) != (1, 1))))
            c = abs(c)
            assert c
            while c > 1:
                if c % 2 == 0:
                    d, c = step(0, c, 0)
                else:
                    d, c = step(0, c, 1)
                    while c % 2 == 0:
                        d, c = step(d, c, 0)
                    d, c = step(d, c, 1)
                assert d == 0 and c
                c = abs(c)
    for start, target in ((74, 17), (75, 16), (76, 17)):
        state = start
        odd = 0
        for _ in range(7):
            odd += state & 1
            state = T(state)
        assert state == target and odd == 3
    print('Pair normalization cases', 17 * 151, 'seven-step rows', 3)


def check_averages():
    # Scale the progression length down to allow a full direct sum.
    cases = 0
    for t in range(4, 10):
        modulus, period = 2**(t + 1), 2**(t - 1)
        values = list(range(modulus))
        for _ in range(t):
            values = [T(x) for x in values]
        signs = [1 - 2 * (x % 2) for x in values]
        for q in (2, 3, min(11, 2**(t - 2))):
            squared = 0
            for d in range(period):
                stride = pow(3, d, modulus)
                squared += sum(sum(signs[(x + j * stride) % modulus]
                                   for j in range(q))**2 for x in range(modulus))
            assert squared == period * modulus * q
            cases += 1
    print('Exact progression averages', cases)


if __name__ == '__main__':
    check_small_pair()
    check_averages()
    results = Counter(orbit(w) for n in range(6) for w in product(range(3), repeat=n))
    print('Program count', sum(results.values()), 'period factors', dict(sorted(results.items())))
    assert sum(results.values()) == 364 and set(results) == {1, 2, 3, 5}
