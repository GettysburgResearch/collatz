"""Exact finite identities for G6, G7 and G9. No asymptotic inference."""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product


def check(ok):
    if not ok:
        raise ArithmeticError("finite identity failed")


def affine(word):
    """Return q, beta numerator and 2**length, all integers."""
    q, a, d = 0, 0, 1
    for bit in word:
        q, a, d = q + bit, (1 + 2 * bit) * a + bit * d, 2 * d
    return q, a, d


def trit_test():
    """Compare inverse recursion, congruence enumeration and odd grids."""
    table = [1]
    grid_count = 0
    for k in range(1, 11):
        m = 3**k
        step = 2**k
        nxt = []
        for y in range(m):
            d = max(step, table[(2 * y) % len(table)])
            if y % 3 == 2:
                d = max(d, 3 * table[((2 * y - 1) // 3) % len(table)])
            nxt.append(d)
        table = nxt
        direct = [step] * m
        stops = defaultdict(int)
        for j in range(1, k + 1):
            for word in product((0, 1), repeat=j):
                r, a, den = affine(word)
                mod = 3**r
                gain = mod * (step // den)
                if gain > step:
                    residue = (a * pow(den, -1, mod)) % mod
                    for y in range(residue, m, mod):
                        direct[y] = max(direct[y], gain)
                    # First crossing, reading the gain from the right.
                    g = Q(1)
                    prior = Q(1)
                    for bit in reversed(word):
                        prior = max(prior, g)
                        g *= Q(1 + 2 * bit, 2)
                    for height in (2, 4, 8):
                        stops[height] += prior <= height < g
        check(direct == table)
        inv = pow(step, -1, m)
        for height in (2, 4, 8):
            haar = Q(sum(v > height * step for v in table), m)
            check(height**2 * haar <= 1)
            for sign in (-1, 1):
                labels = range(height * step + 1, 8 * height * step, 2)
                count = sum(table[(sign * z * inv) % m] > height * step for z in labels)
                check(abs(count - len(labels) * haar) <= stops[height])
                grid_count += 1
    print("maximal-gain residue tests", sum(3**k for k in range(1, 11)),
          "signed grid tests", grid_count)


def trajectory(source, word):
    x = Q(source)
    values = [x]
    for bit in word:
        x = ((1 + 2 * bit) * x + bit) / 2
        values.append(x)
    return values


def cut(source, word, bound):
    values = trajectory(source, word)
    i = max(i for i, z in enumerate(values) if z <= bound)
    return word[i:], values[i]


def primitive_pair(w, z, v, zz):
    """Test the affine identities in MOVING_TAIL §2 on one actual pair."""
    if len(w) < len(v):
        w, z, v, zz = v, zz, w, z
    r, a, den = affine(w)
    s, aa, dd = affine(v)
    h = len(w) - len(v)
    d = r - s
    b = Q(a * dd - aa * den, den * 3**s)
    check((b * 2**h * 3**max(0, -d)).denominator == 1)
    check(zz == Q(3)**d * z / 2**h + b)
    # Simulate a parity-consistent ordinary representative of w.
    x = (-a * pow(3**r, -1, den)) % den + den
    y = Q(3)**d * x / 2**h + b
    check(y.denominator == 1)
    xs, ys = trajectory(x, w), trajectory(y, v)
    check(xs[-1] == ys[-1] and w[-1] != v[-1])
    zero_offsets = 0
    for i in range(len(v)):
        xx, yy = xs[h + i], ys[i]
        check(xx % 2 == w[h + i] and yy % 2 == v[i])
        k = sum(w[:h + i]) - sum(v[:i]) - d
        shift = yy - Q(3)**(-k) * xx
        check(shift.denominator % 2 == 1)
        check((shift.numerator % 2 == 1) == (w[h + i] != v[i]))
        if k == 0:
            zero_offsets += 1
            q1, b1, _ = affine(w[h + i:])
            q2, b2, _ = affine(v[i:])
            check(shift.denominator == 1 and shift != 0)
            check(shift == Q(b1, 3**q1) - Q(b2, 3**q2))
    return zero_offsets


def support_test():
    sources = range(1, 5)
    previous = None
    pairs = unequal = offsets = representatives = 0
    for n in range(1, 15):
        den = 2**n
        fibres = defaultdict(list)
        for word in product((0, 1), repeat=n):
            r, a, _ = affine(word)
            for v in sources:
                u = 3**r * v + a
                if u % 2:
                    fibres[u].append((v, word))
        canonical = {}
        for u, history in fibres.items():
            v, word = min(history)
            canonical[u] = (v, word)
            if previous is not None:
                last = word[-1]
                prefix = (u - last * (den // 2)) // (1 + 2 * last)
                check(previous[prefix] == (v, word[:-1]))
                representatives += 1
            if (u < 8 * den and n > 9) or len(history) == 1:
                continue
            # Actual stopping suffixes above height 8. For small n also
            # inspect pairs in the compact range using the entire words.
            cut_words = [cut(v, w, 5) if u >= 8 * den else (w, Q(v))
                         for v, w in history]
            for w, z in cut_words:
                if w[-1] == 0:
                    for other, zz in cut_words:
                        if other[-1] == 1:
                            pairs += 1
                            unequal += len(w) != len(other)
                            offsets += primitive_pair(w, z, other, zz)
        if previous is not None:
            left = set(previous)
            right = {3 * z + den // 2 for z in previous}
            check(left | right == set(fibres))
            for level in (1, 3, 9, 27):
                threshold = level * den
                count = lambda values: sum(u >= threshold for u in values)
                check(count(fibres) == count(left) + count(right) - count(left & right))
        previous = canonical
    check(unequal and offsets)
    print("canonical prefix tests", representatives, "primitive collision pairs", pairs,
          "unequal lengths", unequal, "zero K tests", offsets)


if __name__ == "__main__":
    trit_test()
    support_test()
