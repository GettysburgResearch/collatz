"""Finite checks of BINARY equations (2), (10), (11) and the optimizer.

Run with Python 3. No external dependencies. Entropy checks use floats.
"""
from collections import Counter, defaultdict
from math import exp, log

A = log(2)
B = log(3)


def numerator(bits, n):
    d, q = 0, 0
    for j in range(n):
        if bits >> j & 1:
            d = 3 * d + (1 << j)
            q += 1
    return d, q


def trit(d, n, q):
    return d * pow(2, -n, 3**q) % 3**q


def inspect_word(bits, n):
    d, q = numerator(bits, n)
    z = trit(d, n, q)
    for i in range(n + 1):
        dp, p = numerator(bits, i)
        dv, v = numerator(bits >> i, n - i)
        assert q == p + v
        assert d == 3**v * dp + 2**i * dv
        assert z % 3**v == trit(dv, n - i, v)
        zp = trit(dp, i, p)
        assert (2**(n-i) * z - dv - 3**v * zp) % 3**q == 0
    return d, q


def entropy(masses):
    n = sum(masses)
    return sum(m / n * log(n/m) for m in masses if m)


def inspect_sum(words, n):
    """A uniform law on a list of (word,numerator) pairs."""
    t = []
    for i in range(n):
        rows = defaultdict(Counter)
        for word, d in words:
            rows[word % 2**i][word >> i & 1] += 1
        assert len(rows) == len({d % 2**i for _, d in words})
        t.append(sum(min(row[0], row[1]) for row in rows.values()) / len(words))
    sums = Counter({0: 1})
    for k in range(1, 4):
        next_sums = Counter()
        for total, count in sums.items():
            for _, d in words:
                next_sums[total + d] += count
        sums = next_sums
        assert sum(sums.values()) == len(words)**k
        lower = A * sum(1 - (1 - 2 * t0)**k for t0 in t)
        assert lower <= entropy(sums.values()) + 1e-10


def h(t):
    return -t * log(t) - (1-t) * log(1-t) if 0 < t < 1 else 0


def bound(r):
    d = max(r, 1-r)
    x = exp(-B*r)
    return h(r)-B*r if d <= x else (1-d) * log(x/(1-x))


def inspect_optimizer(r):
    s = min(r, 1-r)
    p_star = min(1, s/(1-exp(-B*r)))

    def value(p):
        return p * (h(min(.5, s/p))-B*r)

    cap = bound(r)
    assert abs(value(p_star) - cap) < 1e-11
    assert cap >= max(0, h(r)-B*r) - 1e-11
    assert cap <= A - B*r + 1e-11
    assert all(value(i/1000) <= cap + 1e-11 for i in range(1, 1001))


def main():
    checked = 0
    for n in range(1, 10):
        families = defaultdict(list)
        for word in range(2**n):
            d, q = inspect_word(word, n)
            families[q].append((word, d))
        for family in families.values():
            for test in [family, family[::3], family[::5]]:
                inspect_sum(test, n)
                checked += 1
    for i in range(1, 631):
        inspect_optimizer(i/1000)
    print(f"Checked all words through length 9, {checked} sum laws, 630 slopes.")
    for r in [.174, .5, .5478, .556, .58, .6, .61, .625]:
        print(f"r={r:g} lower={max(0, h(r)-B*r):.9f} "
              f"upper={bound(r):.9f} width={A-B*r:.9f}")


if __name__ == "__main__":
    main()
