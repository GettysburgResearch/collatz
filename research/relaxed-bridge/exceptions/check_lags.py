"""Finite identities for Cone, Supply and Lags. Python 3 standard library."""

from fractions import Fraction as F
from math import log2


def words(d, budget):
    if d == 0:
        yield ()
        return
    for g in range(1, budget - d + 2):
        for w in words(d - 1, budget - g):
            yield (g,) + w


def numerator(w):
    z = u = 0
    for g in reversed(w):
        # This loop constructs the reverse numerator by adding one
        # earlier gap at a time. The next previously included total
        # determines the newly added power of two.
        z = (1 << u) + 3 * z
        u += g
    return z


def block(w, a, b, L):
    D = [0]
    for g in w:
        D.append(D[-1] + b * g - a)
    assert min(D) >= 0
    while len(w) >= L:
        least = min(D[L:])
        j = max(i for i in range(L, len(D)) if D[i] == least)
        u = sum(w[:j])
        z = numerator(w[:j])
        suf = w[L:j]
        d = len(suf)
        assert 3 * numerator(suf) <= d * 3**d
        assert z == 2 ** sum(suf) * numerator(w[:L]) + 3**L * numerator(suf)
        assert u * b >= a * j
        w = w[j:]
        D = [x - least for x in D[j:]]
        assert min(D) >= 0


def cone_checks():
    nwords = matches = 0
    for d in range(1, 9):
        seen = set()
        for w in words(d, 15):
            u = sum(w)
            z = numerator(w)
            assert (u, z) not in seen
            seen.add((u, z))
            nwords += 1
            # Compare the fixed residue with actual integral inversions.
            m = 3**d
            y = z * pow(2, -u, m) % m
            if y % 2 == 0:
                y += m
            t = y
            for g in w:
                t, rem = divmod((t << g) - 1, 3)
                assert rem == 0 and t > 0 and t % 2
            assert 3**d * t + z == (y << u)
            for g in reversed(w):
                t, rem = divmod(3 * t + 1, 2**g)
                assert rem == 0 and t % 2
            assert t == y
            for a, b in ((1, 1), (4, 3), (3, 2), (19, 12)):
                if all(b * sum(w[:i]) >= a * i for i in range(1, d + 1)):
                    block(w, a, b, 2)
                    matches += 1
    print(f"{nwords} gap words, {matches} admissible word/slope pairs")


def trit_checks():
    # Truncate in trits only. Sum the infinite geometric gap tail
    # exactly over its period modulo 3^d.
    for theta in (F(1, 3), F(2, 5), F(1, 2)):
        q = 1 - theta
        row = [F(1)]
        previous = F(1)
        for d in range(1, 5):
            m = 3**d
            h = 2 * (m // 3)
            next_row = [F(0)] * m
            for g in range(1, h + 1):
                mass = theta * q**(g - 1) / (1 - q**h)
                t = pow(2, -g, m)
                for v, prob in enumerate(row):
                    next_row[t * (1 + 3 * v) % m] += prob * mass
            assert sum(next_row) == 1
            I = F(0)
            for i, total in enumerate(row):
                parts = next_row[i::m // 3]
                assert sum(parts) == total
                if total:
                    I += (3 * sum(c * c for c in parts) / total - total) / 2
            assert 0 <= I <= previous
            row, previous = next_row, I


def records():
    # Finite odd paths. Use a terminal cutoff in the correction
    # everywhere, then verify the valid finite analogues exactly.
    for x in range(1, 300, 2):
        w = []
        y = x
        for _ in range(12):
            z = 3 * y + 1
            g = (z & -z).bit_length() - 1
            w.append(g)
            y = z >> g
        # sigma=3/2 gives b=log2(3)-3/2. Record selection uses
        # minimization of 3t-2S_t, which is twice the normalized
        # log height change.
        scores = [3 * t - 2 * sum(w[:t]) for t in range(len(w) + 1)]
        d = scores.index(min(scores))
        inv = tuple(reversed(w[:d]))
        assert all(2 * sum(inv[:i]) > 3 * i for i in range(1, d + 1))
        r = (3**d * x + numerator(inv)) // 2 ** sum(inv)
        v = F(2 ** sum(w[d:]) * y, 3 ** (len(w) - d))
        assert v - r == sum(F(2 ** sum(w[d:l]), 3 ** (l - d + 1))
                            for l in range(d, len(w)))
        for k in (0, 1, 3):
            u = 2**k * x
            for _ in range(k):
                assert u % 2 == 0
                u //= 2
            assert u == x
            assert 2**k * v * 2 ** sum(inv) / 3**d == (
                F(2 ** (k + sum(w)) * y, 3 ** len(w))
            )


def numerical_identities():
    gamma = log2(3)
    for r in range(31):
        s = (gamma - 1) + (2 - gamma) * r / 30
        a = 1 / (1 - 2**(-s))
        H = a * log2(a) - (a - 1) * log2(a - 1)
        sigma = log2(3 * (2**s - 1)) / s
        assert abs(H - gamma - s * (a - sigma)) < 2e-14
        assert abs(1 + 3 ** (s * sigma / gamma - 1) - 2**s) < 2e-14
    lo, hi = gamma - 1, 1
    for _ in range(60):
        mid = (lo + hi) / 2
        if log2(3 * (2**mid - 1)) / mid < 26 / 17:
            lo = mid
        else:
            hi = mid
    assert 0.8983392 < lo <= hi < 0.8983393
    print("trit, truncated-height and numerical parameter checks passed")


if __name__ == "__main__":
    cone_checks()
    trit_checks()
    records()
    numerical_identities()
