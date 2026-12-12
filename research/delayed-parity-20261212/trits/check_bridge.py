"""Exact controls for CLOCKS, TILTED, and BRIDGE. No limiting tests."""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import comb


def require(value):
    if not value:
        raise AssertionError("finite trit bridge identity failed")


def clock_condition():
    # TILTED (4), v=4/3, q=4, p=11/20. Upper-bound radicals
    # with rational enclosures. N counts slots beyond the initial pair.
    p = Fraction(11, 20)
    n = 512
    cube_3p4 = Fraction(64992, 100000)
    cube_z4 = Fraction(34484, 100000)
    fourth_three = Fraction(13161, 10000)
    require(cube_3p4**3 > 3 * p**4)
    require(cube_z4**3 > (1 - p)**4)
    require(fourth_three**4 > 3)
    upper_fourth_power = ((1 - p + fourth_three * p)**8
                          * (n + 1) * (cube_3p4 + cube_z4)**(3 * n))
    require(upper_fourth_power < 1)


def offsets(block):
    at = 0
    grade = 0
    for i, bit in enumerate(block, 1):
        if bit:
            at += 3**grade << (len(block) - i)
            grade += 1
    return at


def clocks(length):
    m = 2**length
    lists = {}
    for bits in product((0, 1), repeat=length):
        lists.setdefault((sum(bits), sum(bits[:2])), []).append(offsets(bits))
    for (r, h), values in lists.items():
        require(len(set(x % m for x in values)) == len(values))
        require(len(values) == comb(2, h) * comb(length - 2, r - h))
        if h == 1:
            # True list = reduced list plus an independent displacement.
            reduced = [offsets(bits) for bits in product((0, 1), repeat=length)
                       if sum(bits) == r and bits[:2] == (0, 1)]
            require(sorted(values) == sorted(reduced + [x + m // 4 for x in reduced]))
    return lists


def energy(values, size):
    cells = Counter(x % size for x in values)
    return Fraction(size * sum(y * y for y in cells.values()), len(values)**2)


def reversed_lifts():
    total = 0
    for length in range(2, 7):
        m = 2**length
        digits = clocks(length)
        for (r, _), outer in digits.items():
            a = 3**r
            for (s, _), inner in digits.items():
                b = 3**s
                joint = [m * x + a * y for x in outer for y in inner]
                increment = energy(joint, a * b) - energy(outer, a)
                # First lift v/b nonzero, second Mv/(ab).
                # Exact orthogonality over v mod ab, excluding multiples of b.
                diff1 = Counter(x - y for x in outer for y in outer)
                diff2 = Counter(x - y for x in inner for y in inner)
                lift_sum = 0
                for x, u in diff1.items():
                    for y, v in diff2.items():
                        t = m * x + a * y
                        lift_sum += u * v * (a * b * (t % (a * b) == 0)
                                             - a * (t % a == 0))
                require(Fraction(lift_sum, len(joint)**2) == increment >= 0)
                total += 1
    return total


def bridge():
    checks = 0
    words = 0
    for n in range(2, 12):
        for k in range(1, n):
            p = Fraction(k, n)
            delta = [1, 0]
            for j in range(1, n):
                delta.append(-j * ((1 - 2 * p) * delta[j]
                                   + p * (1 - p) * delta[j - 1]) / (n - j))
            for t in range(n + 1):
                for h in range(t + 1):
                    # A single t-bit word of weight h. Expand
                    # (p+z)^h (1-p-z)^(t-h) and apply the delta functional.
                    actual = (Fraction(comb(n - t, k - h), comb(n, k))
                              if 0 <= k - h <= n - t else 0)
                    lifted = sum(comb(h, a) * p**(h - a)
                                 * comb(t - h, b) * (1 - p)**(t - h - b)
                                 * (-1)**b * delta[a + b]
                                 for a in range(h + 1) for b in range(t - h + 1))
                    require(actual == lifted)
                    checks += 1
                    words += comb(t, h)
    return checks, words


def composition():
    total = 0
    previous = None
    for n in range(1, 11):
        all_words = [Counter() for _ in range(n + 1)]
        final_one = [Counter() for _ in range(n + 1)]
        for word in product((0, 1), repeat=n):
            k = sum(word)
            y = offsets(word) * pow(2, -n, 3**k) % (3**k)
            all_words[k][y] += 1
            if word[-1]:
                gaps = []
                start = 0
                for end in range(1, n + 1):
                    if word[end - 1]:
                        gaps.append(end - start)
                        start = end
                addr = 0
                for g in reversed(gaps):
                    addr = (1 + 3 * addr) * pow(2, -g, 3**k) % (3**k)
                require(y == addr)
                final_one[k][addr] += 1
                total += 1
        if previous:
            for k in range(1, n):
                require(all_words[k] == previous[k] + final_one[k])
        previous = all_words
    return total


if __name__ == "__main__":
    clock_condition()
    checks, words = bridge()
    print(f"trit bridge: {reversed_lifts()} two-block lifts, {checks} count classes"
          f" ({words} words), {composition()} compositions, L=514 clock condition")
