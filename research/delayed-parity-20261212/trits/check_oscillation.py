"""Finite exact tests for OSCILLATION. No Haar limit or uniform bounds."""
from collections import Counter
from fractions import Fraction
from itertools import product


def require(test):
    if not test:
        raise AssertionError("finite identity failed")


def score(w):
    return 11 * len(w) - 20 * sum(w)


def root(w):
    return all(score(w[:i]) <= 0 for i in range(1, len(w) + 1))


def strict(w):
    return all(score(w[i:]) > 0 for i in range(len(w)))


def split(w, k):
    if k == 0:
        return w, ()
    p = [i for i, b in enumerate(w) if b][-k]
    return w[:p], w[p:]


def affine(w):
    mult = 1
    add = 0
    for i, bit in enumerate(w):
        if bit:
            mult *= 3
            add = 3 * add + (1 << i)
    # The true image is (mult * x + add) / 2**len(w).
    return mult, add


def label(w):
    mult, add = affine(w)
    return (add * pow(2, -len(w), mult)) % mult


def check(max_grade):
    depth = max_grade * 20 // 11
    scale = 1 << depth
    words = 0
    cuts = 0
    direct = Counter()
    conditional = Counter()
    spacing = {}
    for n in range(1, depth + 1):
        for w in product((0, 1), repeat=n):
            q = sum(w)
            if q > max_grade:
                continue
            y = label(w)
            mult, add = affine(w)
            spacing.setdefault((n, q, y), []).append(add)
            if not root(w):
                continue
            words += 1
            for k in range(q):
                u, w0 = split(w, k)
                require(root(u) and sum(w0) == k)
                require((y - label(w0)) % (3**k) == 0)
                # The suffix is split at its first prefix maximum.
                cut = max(range(len(w0) + 1), key=lambda j: score(w0[:j]))
                a, v = w0[:cut], w0[cut:]
                i = k - sum(v)
                require(strict(a) and root(v) and root(u + a))
                require(split(u + a, i) == (u, a))
                require(sum(u + a) > i)
                require(not a or a[0] == 1)
                require(not v or v[0] == 1)
                cuts += 1
                if strict(w0):
                    # The full legal cylinder contributes to one depth-k ball.
                    direct[q, k, y % (3**k)] += mult * (scale >> n)
                    # Given this ball the prefix is legal with probability
                    # 3**(-sum(u)). The conditional contribution is a_w0 2^-|u|.
                    conditional[q, k, label(w0)] += (3**k) * (scale >> n)
                    m2, a2 = affine(w0)
                    m1, a1 = affine(u)
                    require(Fraction(add, mult) == Fraction(a1, m1)
                            + Fraction(a2 << len(u), mult))
                    require(m1 * m2 == mult)
    for (q, k, y), mass in direct.items():
        require(mass == conditional[q, k, y] * 3**(q - k))
    require(set(direct) == set(conditional))
    for (_, q, _), lst in spacing.items():
        a = sorted(lst)
        require(all(v - u >= 3**q for u, v in zip(a, a[1:])))
    return words, cuts, len(direct), sum(len(a) - 1 for a in spacing.values())


if __name__ == "__main__":
    print("Roots, suffix cuts, conditional cells, spacings:", check(7))
