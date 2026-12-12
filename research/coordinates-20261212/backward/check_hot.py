"""Finite arithmetic checks in HOT, OVERHANG, and SLIDING."""

from collections import Counter
from itertools import product
from math import gcd


def centered(value, modulus):
    return (value + modulus // 2) % modulus - modulus // 2


def runs(support):
    """Half-open intervals of nonzero carries."""
    intervals = []
    for j in support:
        if intervals and j == intervals[-1][1]:
            intervals[-1][1] += 1
        else:
            intervals.append([j, j + 1])
    return intervals


def check_piece(bits, h, d, xi):
    q = [0]
    for b in bits:
        q.append(q[-1] + b)
    s = len(bits)
    pure = not h
    assert pure or h >= q[-1]
    D = [(q[-1] if pure else h) - k for k in q]
    U = [j if pure else 0 for j in D]
    mod = [d * 3 ** (0 if pure else j) for j in D]
    a = [
        centered(xi * pow(2, -t, m) * 3 ** (q[t] if pure else 0), m)
        for t, m in enumerate(mod)
    ]
    e = []
    for t in range(s):
        z = a[t] * 3 ** (U[t] - U[t + 1]) - 2 * a[t + 1]
        assert z % mod[t + 1] == 0
        e.append(z // mod[t + 1])
        if all(10 * abs(a[i]) < mod[i] for i in (t, t + 1)):
            assert not e[-1]

    total = 2**s * 3 ** U[s] * a[s]
    for l, r in runs(i for i in range(s) if e[i]):
        value = sum(
            2 ** (t - l) * 3 ** (D[t + 1] - D[r]) * e[t]
            for t in range(l, r)
        )
        total += 2**l * d * 3 ** D[r] * value
    assert total == 3 ** U[0] * a[0]

    lift = (xi * pow(2, -s, mod[0])) % mod[0]
    if pure:
        lift *= 3 ** q[-1]
    for t in range(s + 1):
        u = s - t
        b = q[-1] - q[u]
        for i in (0, 1, 3, 17):
            z = 2 ** (t + i) * lift
            den = mod[s] * 3**b
            assert (z * mod[u] - 2**i * a[u] * den) % (den * mod[u]) == 0


def check_swap(h, d, xi, t, j):
    m = 3**h * d
    base = xi * pow(2, -t, m) * 3**j
    dif = 6 * pow(16, -1, m) * base
    assert (8 * dif - 3 * base) % m == 0
    if 10 * abs(centered(3 * base, m)) >= m:
        assert 80 * abs(centered(dif, m)) >= m


def gap_word(x, n):
    y = x
    gaps = []
    for _ in range(n):
        y = 3 * y + 1
        g = 0
        while y % 2 == 0:
            y //= 2
            g += 1
        gaps.append(g)
    return tuple(reversed(gaps)), y


def compositions(s, n):
    if n == 1:
        if s >= 1:
            yield (s,)
    else:
        for k in range(1, s):
            for v in compositions(s - k, n - 1):
                yield (k,) + v


def check_slice(n, q):
    lo, hi = -275, 612
    m = 3**n
    direct = Counter()
    decoded = Counter()
    for x in range(lo, hi, 2):
        word, y = gap_word(x, n)
        s = sum(word)
        if s <= 11 and lo * m <= 2**s * y < hi * m:
            direct[x % q, tuple(sorted(word)), y] += 1

    for s in range(n, 12):
        for word in compositions(s, n):
            off = elapsed = 0
            for j, k in enumerate(word):
                elapsed += k
                off += 3**j * 2 ** (s - elapsed)
            b = off * pow(2, -s, m * q) % (m * q)
            for y in range(lo * m // 2**s, hi * m // 2**s + 1):
                if y % 2 and lo * m <= y * 2**s < hi * m and (y - b) % m == 0:
                    x = (2**s * y - off) // m
                    assert gap_word(x, n) == (word, y)
                    r = (2**s * (y - b) // m) % q
                    assert x % q == r
                    if lo <= x < hi:
                        decoded[r, tuple(sorted(word)), y] += 1
    assert decoded == direct
    return sum(decoded.values())


if __name__ == "__main__":
    cases = 0
    for digits in product((0, 1), repeat=7):
        for modulus in (1, 5, 7, 25):
            for unit in (1, 2, 17, 23):
                for depth in (sum(digits) + 1, 0):
                    if depth or modulus > 1:
                        assert gcd(3**depth * modulus, unit) == 1
                        check_piece(digits, depth, modulus, unit)
                        check_swap(depth, modulus, unit, len(digits), sum(digits))
                        cases += 1
    checks = sum(check_slice(n, q) for n in (1, 3, 5) for q in (3, 5, 9, 15))
    print(f"{cases} mixed phases and {checks} prescribed-class endpoints checked")
