"""Exact finite checks for the cycle-block arithmetic, including all cuts."""

from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import gcd


def require(condition, case):
    if not condition:
        raise ValueError(case)


def rotate(items, index):
    return items[index:] + items[:index]


def carry(word):
    value = 0
    grade = 0
    for j, bit in enumerate(word):
        if bit:
            value = 3 * value + (1 << j)
            grade += 1
    return value, grade


def prefix(word, positions):
    return tuple(int(j in positions) for j in range(word))


def primitive(word):
    return all(word != rotate(word, j) for j in range(1, len(word)))


def abstract_check(stats):
    for a, b in ((2, 1), (4, 3), (5, 2), (8, 3)):
        for d in (2, 3, 4):
            g = (a**d-b**d)//(a-b)
            weights = [a**i*b**(d-1-i) for i in range(d)]
            for digits in product(range(-2, 4), repeat=d):
                totals = [sum(t*c for t, c in zip(weights, rotate(digits, j)))
                          for j in range(d)]
                h = g//gcd(g, totals[0])
                require(all(w*h % g == 0 for w in totals), (a, b, digits))
                levels = [h*w//g for w in totals]
                for j, digit in enumerate(digits):
                    inc, rem = divmod(h*digit-levels[j], a)
                    require(rem == 0 and levels[(j+1) % d]-levels[j] == (a-b)*inc,
                            (a, b, digits, j))
                if max(digits) > min(digits):
                    require(h*(max(digits)-min(digits)) >= a+b, digits)
                stats["abstract lists"] += 1
            tight = (a, -b) + (0,)*(d-2)
            total = sum(t*c for t, c in zip(weights, tight))
            require(total % g == 0 and max(tight)-min(tight) == a+b, (a, b, d))
            stats["sharp abstract lists"] += 1


def power_gap_check(stats):
    for n in range(2, 256):
        b = 3**n
        a = 1 << b.bit_length()
        require((1 << n)*(a-b) > a, n)
        stats["small gap exponents"] += 1
    require(2**256 > 1800*512**14 and 257**14 < 2*256**14, "gap onset")


def check_projected(word, d, s, n, h, stats):
    odd = [j for j, bit in enumerate(word) if bit]
    odd += [j + len(word) for j in odd]
    support = {j % n for j in range(d*n) if odd[j+n]-odd[j] != s}
    require(support, (word, d, "empty support"))
    if len(support) == n:
        return
    w = min(max((j-cut) % n for j in support)+1 for cut in support)
    require(w < n, (word, d, w))
    require(h*(1 << (s-n))*(3**w-2**w) > 2**s+3**n, (word, d, w, h))
    stats["proper projected windows"] += 1
    if 3**w <= 2**n:
        require(h > 1, (word, d, w, h))
        stats["projected windows excluding complete cancellation"] += 1


def check_partition(word, blocks, n, h, a, b, stats):
    ws = [carry(block)[0] for block in blocks]
    span = max(ws)-min(ws)
    require(span > 0 and h*span >= a+b, (word, h))
    d = len(blocks)
    z = [Fraction(carry(rotate(word, j*len(blocks[0])))[0], a**d-b**d)
         for j in range(d)]
    for i, j in combinations(range(d), 2):
        first, second = i*len(blocks[0]), j*len(blocks[0])
        f = 0
        while word[(first+f) % len(word)] == word[(second+f) % len(word)]:
            f += 1
        raw_back = r = 0
        while word[(first-raw_back-1) % len(word)] == word[(second-raw_back-1) % len(word)]:
            raw_back += 1
            r += word[(first-raw_back) % len(word)]
        scaled = h*(z[i]-z[j])
        modulus = (1 << f)*3**r
        require(scaled.denominator == 1 and scaled.numerator % modulus == 0,
                (word, i, j, scaled, modulus))
        require(h*span > (a-b)*modulus, (word, i, j, h))
        stats["two-sided comparisons"] += 1
        if blocks[i] == blocks[j]:
            require(h > 1, (word, i, j, h))
            stats["identical block comparisons"] += 1


def necklace_check(stats):
    for length in range(4, 17):
        for word in product(range(2), repeat=length):
            k = sum(word)
            if not k or 3**k >= 2**length or gcd(length, k) == 1:
                continue
            if any(rotate(word, j) <= word for j in range(1, length)):
                continue
            stats["primitive positive necklaces"] += 1
            c, _ = carry(word)
            for d in range(2, gcd(k, length)+1):
                if k % d or length % d:
                    continue
                s, n = length//d, k//d
                a, b = 2**s, 3**n
                g = (a**d-b**d)//(a-b)
                h = g//gcd(g, c)
                check_projected(word, d, s, n, h, stats)
                for cut in range(s):
                    rotated = rotate(word, cut)
                    blocks = [rotated[i:i+s] for i in range(0, length, s)]
                    if all(sum(block) == n for block in blocks):
                        check_partition(rotated, blocks, n, h, a, b, stats)
                        stats["equal-grade partitions"] += 1


def examples(stats):
    x = prefix(11, {0, 1, 2, 5, 7, 8})
    y = prefix(11, {0, 5, 6, 7, 8, 9})
    word = x+y
    require(primitive(word), word)
    require(carry(x) == (1441, 6) and carry(y) == (6995, 6), (x, y))
    det = 2**22-3**12
    require(Fraction(carry(word)[0], det) == Fraction(5537, 1319), word)
    require(Fraction(carry(y+x)[0], det) == Fraction(2899, 1319), word)
    x = prefix(9, {0, 1, 2, 3, 8})
    y = prefix(9, {0, 5, 6, 7, 8})
    require(primitive(x+y), x+y)
    w = x+y
    g = 2**9+3**5
    h = g//gcd(carry(w)[0], g)
    require(sum(x[:4])-sum(y[:4]) == 3, w)
    check_projected(w, 2, 9, 5, h, Counter())
    stats["worked examples"] += 2


def main():
    stats = Counter()
    abstract_check(stats)
    power_gap_check(stats)
    necklace_check(stats)
    examples(stats)
    for name in sorted(stats):
        print(f"{name}: {stats[name]}")


if __name__ == "__main__":
    main()
