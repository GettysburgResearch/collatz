"""Finite identities for Blocks, Errors, Packing and OptimalSupply.

All arithmetic is exact, including collision and frequency path checks.
The asymptotic entropy and Diophantine lemmas are outside the scope.
"""

from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd


def composition_digits(b, u):
    raw = []
    for cuts in combinations(range(1, u), b - 1):
        raw.append(sum(3**j << (u - t) for j, t in enumerate(cuts + (u,))))
    assert len(set(raw)) == len(raw) > 3**b
    step = gcd(*(a - min(raw) for a in raw))
    return [(a - min(raw)) // step for a in raw]


def frequency_check(b, u, n):
    P, Q = 3**b, 2**u
    mod = P**n
    A = composition_digits(b, u)
    eps = F(1, 2 * P * len(A))
    assert eps + (1 - eps) / len(A) < F(1, P)
    bases = [P**i * Q**(n - 1 - i) for i in range(n)]
    total_words = 0
    signed_sum = F(0)
    for mask in product((0, 1), repeat=n):
        choices = [A if bit else [0] for bit in mask]
        digits = [sum(a * v for a, v in zip(w, bases))
                  for w in product(*choices)]
        assert len(digits) == len(set(digits))
        total_words += len(digits)
        c = Counter(t % mod for t in digits)
        collision = F(sum(t * t for t in c.values()), len(digits)**2)
        # Reverse masks and evaluate the same collision using the Fourier
        # coefficients' integer phase indices. Character orthogonality.
        phase = Counter(sum(a * P**(n - j) * Q**j
                            for j, a in enumerate(w, 1)) % mod
                        for w in product(*choices[::-1]))
        assert c == Counter({i * pow(Q, -1, mod) % mod: m
                             for i, m in phase.items()})
        signed_sum += eps**mask.count(0) * (1 - eps)**sum(mask) * collision
    assert F(1, mod) <= signed_sum <= 1
    roots = set()
    for ell in range(mod):
        h = ell * pow(Q, -n - 1, mod) % mod
        row = tuple(h * Q**j * P**(n - j) % mod for j in range(1, n + 1))
        assert row[0] != 0 if ell % P else row[0] == 0
        assert row[::-1] == tuple(
            ell * P**(j - 1) * pow(Q, -j, mod) % mod for j in range(1, n + 1)
        )
        roots.add(row)
    assert len(roots) == mod
    return total_words


def depth(z, left, P, Q, B_num, B_den, mod):
    t = abs(z) * B_den
    r = B_num * mod
    d = 0
    while d < left and Q * t <= P * r:
        t *= Q
        r *= P
        d += 1
    return d


def lift(z, mod, num, den):
    return z - mod * ((z * den + mod * (den - num)) // (mod * den))


def paths(P, Q, n, num, den):
    # Use the threshold as B except for the centered case, where
    # B is chosen strictly inside its allowed interval.
    if 2 * num == den:
        B_num, B_den = P + 3 * Q, 4 * (P + Q)
    else:
        B_num, B_den = num, den
    assert B_num * (P + Q) < Q * B_den
    mod = P**n
    for h in range(mod):
        z = [lift(h * Q**i * P**(n - i), mod, num, den) for i in range(n + 1)]
        d = [depth(z[i], n - i, P, Q, B_num, B_den, mod) for i in range(n + 1)]
        e = []
        old = []
        for i in range(n):
            a, r = divmod(P * z[i + 1] - Q * z[i], mod)
            assert not r and abs(a) < Q
            e.append(a)
            if not a:
                assert d[i] == d[i + 1] + 1
                continue
            for j in old:
                gap = i - j
                c, r = divmod(P**gap * z[i] - Q**gap * z[j], mod)
                assert not r and c
                limit = min(d[i], d[j])
                assert (2 * Q)**gap * P**limit >= Q**limit
            old.append(i)
            if abs(a) < P:
                for l in range(1, d[i] + 1):
                    c, r = divmod(P**l * z[i + l] - Q**l * z[i], mod)
                    assert not r and c % P == a * Q**(l - 1) % P != 0
        # Reconstruct the entire path from depths at nonzero errors only.
        pairs = [(d[i], e[i]) for i in old][::-1]
        x = z[0]
        for i in range(n):
            D = depth(x, n - i, P, Q, B_num, B_den, mod)
            a = pairs.pop()[1] if pairs and pairs[-1][0] == D else 0
            assert a == e[i]
            x, r = divmod(Q * x + a * mod, P)
            assert not r and x == z[i + 1]
        assert not pairs
    return mod


def regeneration():
    # A word of length n consumes exactly n trits. Every legal window
    # with one extra digit maps onto an entire first-trit class.
    checks = 0
    for n in range(1, 4):
        for word in product(range(1, 7), repeat=n):
            legal = []
            for base in range(3**(n + 1)):
                if not base % 3:
                    continue
                x = base
                for g in word:
                    x, r = divmod((x << g) - 1, 3)
                    if r or x % 3 == 0:
                        break
                else:
                    legal.append(base)
                    values = set()
                    for extra in range(9):
                        y = base + 3**(n + 1) * extra
                        for g in word:
                            y, r = divmod((y << g) - 1, 3)
                            assert not r and y % 3
                        assert y == x + ((3 * extra) << sum(word))
                        values.add(y % 27)
                    assert len(values) == 9
                    checks += 1
            assert len(legal) == 2
    return checks


def controller():
    # Two gaps per round from C back to C, action labels specify their
    # entire source cell. Check the positive exponential tilt identity
    # with weights proportional to 1+t rather than exp(t).
    def step(y, g):
        z, rem = divmod((y << g) - 1, 3)
        if rem or z % 3 == 0:
            return None
        return z

    def apply(y, w):
        for g in w:
            y = step(y, g)
            if y is None:
                return None
        return y

    cells = {}
    label = {}
    for b in range(2, 27, 3):
        cells[b] = []
        for w in product(range(1, 7), repeat=2):
            x = apply(b, w)
            if x is not None and x % 3 == 2:
                assert w not in label
                label[w] = b
                cells[b].append(w)
        assert len(cells[b]) == 2
    raw = {w: F(11, 10) if b == 2 else F(1) for w, b in label.items()}
    Z = sum(raw.values()) / len(label)
    q = {w: value/(len(label)*Z) for w, value in raw.items()}
    assert sum(q.values()) == 1 and max(q.values()) < F(1, 9)
    for y in range(2, 3**6, 3):
        paths = []
        for w in cells[y % 27]:
            x = apply(y, w)
            for v in cells[x % 27]:
                paths.append((w, v))
        assert sum(raw[w]*raw[v] for w, v in paths)/4 == (
            Z*Z * sum(81*q[w]*q[v] for w, v in paths)
        )
    return len(label)


if __name__ == "__main__":
    masks = sum(frequency_check(*t) for t in [(2, 11, 3), (3, 9, 2), (4, 10, 1)])
    rows = sum(paths(*t) for t in [(3, 4, 8, 1, 2), (3, 4, 8, 5, 9),
                                    (9, 16, 4, 3, 5), (9, 2048, 3, 1, 2)])
    print(f"{masks} masked digit words, {rows} Fourier paths, "
          f"{regeneration()} legal source windows, {controller()} return labels")
