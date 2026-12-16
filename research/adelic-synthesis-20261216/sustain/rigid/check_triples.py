"""Finite checks for TRIPLES.md. Standard Python 3, assertions enabled."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, combinations_with_replacement, product
from math import gcd, prod


def odd_block(start, length):
    x, times = [start], [0]
    assert start > 0 and start % 2
    for _ in range(length):
        z = 3 * x[-1] + 1
        e = (z & -z).bit_length() - 1
        x.append(z >> e)
        times.append(times[-1] + e)
    return x, times


def realize(gaps, bits):
    """Lift a prescribed word using its congruence on the terminal odd state."""
    m = len(gaps)
    time = intercept = 0
    for e in gaps:
        intercept = 3 * intercept + 2**time
        time += e
    last_class = intercept * pow(2, -time, 3**m) % 3**m
    last = last_class + 3**m * (2**bits + 1 - (last_class % 2))
    y = last
    for e in gaps[::-1]:
        y, r = divmod(2**e * y - 1, 3)
        assert r == 0 and y % 2
    x, s = odd_block(y, m)
    assert x[-1] == last and s[-1] == time
    return x, s


def check_word(x, s):
    length = len(x) - 1
    corrections = [Fraction(y * 2**t, 3**j * x[0])
                   for j, (y, t) in enumerate(zip(x, s))]
    for i, y in enumerate(x):
        for j in range(i + 1, length + 1):
            g = gcd(y, x[j])
            intercept = 2**(s[j] - s[i]) * x[j] - 3**(j - i) * y
            assert 0 < intercept and intercept % g == 0
            assert g * x[j - 1] <= y * 2**(4 * length)
            assert g * x[j] <= y * 2**(5 * length)
            assert corrections[j] / corrections[i] == prod(
                Fraction(3 * x[k] + 1, 3 * x[k]) for k in range(i, j))
    for i, j, k in combinations(range(len(x)), 3):
        a, b, c = x[i], x[j], x[k]
        for anchor in (1, x[0], a, a*b, b*c, a*b*c):
            assert gcd(anchor, a) * gcd(anchor, b) * gcd(anchor, c) <= (
                anchor * gcd(a, b) * gcd(b, c) * gcd(a, c))
    return corrections


def check_expansion(x, s):
    m = len(x) - 1
    scale = 3**m
    nums = [0]
    for j in range(m):
        nums.append(nums[-1] + 2**s[j] * 3**(m-1-j))
        assert (scale * x[0] + nums[-1]) == x[j+1] * 2**s[j+1] * 3**(m-1-j)
    for a, b in combinations_with_replacement(range(1, m), 2):
        k = nums[a] + nums[b] - nums[m]
        assert k % 2
        # Numerator of the ratio minus one, before reducing.
        diff = k * scale * x[0] + nums[a] * nums[b]
        if scale * x[0] > 2 * nums[m]**2:
            assert 2 * abs(diff) >= scale * x[0]


def check_triples(x, s, corr):
    n = len(x)
    words = list(combinations_with_replacement(range(n), 3))
    groups = {}
    for arr in words:
        groups.setdefault(prod(x[i] for i in arr), []).append(arr)
    total = 0
    for representations in groups.values():
        for aa, bb in combinations(representations, 2):
            c = [aa.count(i) - bb.count(i) for i in range(n)]
            i = sum(j * u for j, u in enumerate(c))
            j = sum(t * u for t, u in zip(s, c))
            assert prod(v**u for v, u in zip(corr, c)) == (
                Fraction(2)**j / Fraction(3)**i)
            assert all(gcd(x[k], prod(x[p] for p in bb)) == x[k] for k in aa)
            total += 1
    diag = sum((1 if len(set(t)) == 1 else 3 if len(set(t)) == 2 else 6)**2
               for t in words)
    assert diag == 6 * n**3 - 9 * n**2 + 4 * n
    raw = Counter(x[i] * x[j] * x[k] for i, j, k in product(range(n), repeat=3))
    assert diag <= sum(m * m for m in raw.values()) <= diag + 72 * total
    return total


def check_small():
    total = 0
    for start in range(3, 1004, 2):
        x, s = odd_block(start, 10)
        if len(set(x)) < len(x):
            continue
        corr = check_word(x, s)
        total += check_triples(x, s, corr)
    assert total > 0  # nontrivial equalities below the height cutoff
    return total


def check_counts():
    # All +/- patterns and cuts satisfying the final-part count.
    patterns = set()
    for h in range(1, 4):
        for signs in product((-1, 1), repeat=2*h):
            if sum(signs) or signs[-1] > 0:
                continue
            neg = [j for j in range(1, len(signs)) if sum(signs[:j]) < 0]
            if neg and 1 in signs[:max(neg)]:
                patterns.add(signs)
    assert patterns == {(1, -1, -1, 1, 1, -1),
                        (-1, 1, -1, 1, 1, -1),
                        (-1, -1, 1, 1, 1, -1)}
    assert Fraction(10, 8) - Fraction(45, 200) > 1
    assert Fraction(1, 256) + Fraction(5, 10**6) < Fraction(1, 200)
    assert (7 * 256 + 1) * 9 < 20000


if __name__ == "__main__":
    check_counts()
    collisions = check_small()
    tests = 0
    for gaps in list(product((1, 2, 5), repeat=5)) + [
            (400, 1, 3, 1, 700), (2, 800, 521, 1, 2), (1, 1, 1, 2, 2000)]:
        x, s = realize(gaps, 160)
        check_expansion(x, s)
        if max(gaps) > 5:
            check_triples(x, s, check_word(x, s))
        tests += 1
    print("PASS:", tests, "prescribed words and", collisions,
          "unordered collisions on small distinct blocks")
