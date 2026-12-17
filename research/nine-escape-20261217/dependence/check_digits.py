"""Finite integer tests for D4 and D5. Run python3 -B check_digits.py."""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb, gcd, prod
from random import Random


def check(condition, context):
    if not condition:
        raise ArithmeticError(context)


def order2(n):
    check(n, "two-order of zero")
    return (n & -n).bit_length()-1


def trajectory(x, n):
    clocks = [0]
    c = [0]
    y = x
    for i in range(n):
        z = 3*y+1
        a = order2(z)
        y = z >> a
        c.append(3*c[-1]+(1 << clocks[-1]))
        clocks.append(clocks[-1]+a)
        check(c[-1] == (y << clocks[-1])-3**(i+1)*x, "transport")
        check(c[-1] < (3**(i+1) << (clocks[-1]-i-1)), "clock bound")
    return clocks, c


def binary_and_boxes(x, clocks, c, rng):
    dates = [2,4,5,7,9]
    digits = [min(2, clocks[j]-clocks[i]) for i, j in zip(dates, dates[1:])]
    digits.append(3)
    values = [F(-c[i], 3**i*x) for i in dates]
    lookup = {}
    for exps in product(*(range(1 << d) for d in digits)):
        value = prod(z**e for z, e in zip(values, exps))
        check(value not in lookup, "repeated normalized product")
        lookup[value] = exps
    pairs = list(lookup.items())
    for _ in range(400):
        (v, e), (w, f) = rng.sample(pairs, 2)
        j = next(j for j in range(len(dates)) if e[j] != f[j])
        u = v / w
        check(order2(u.numerator-u.denominator)
              == clocks[dates[j]]+order2(e[j]-f[j]), "mixed order")
    seen = set()
    for bits in product((0,1), repeat=11):
        chosen = [i+1 for i, e in enumerate(bits) if e]
        value = prod(c[i] for i in chosen)
        triple = (len(chosen), sum(chosen), value)
        check(triple not in seen, "raw product collision")
        seen.add(triple)
    return len(pairs), len(seen)


def row_tails(clocks, c):
    count = 0
    for p in (5,7,11,13,17,19,23,29,31,37,41,43):
        pp = p
        while pp <= max(c):
            hits = [t for t in range(1, len(c)) if c[t] % pp == 0]
            if not hits:
                break
            for i, j in zip(hits, hits[1:]):
                check(pp < 3**(clocks[j]-clocks[i]), "prime power spacing")
                count += 1
            pp *= p
    return count


def kth_power(a, k):
    left = 0
    right = 1 << ((a.bit_length()+k-1)//k)
    while right-left > 1:
        mid = (left+right)//2
        if mid**k <= a:
            left = mid
        else:
            right = mid
    return left**k == a


def modular(clocks, c):
    n = len(c)-1
    check(clocks[n] >= 200, "short terminal clock")
    dates = [i for i in range(1, n+1) if 10*clocks[i] >= 9*clocks[n]][-8:]
    check(len(dates) >= 4, "few dates")
    tested = squares = 0
    for k in range(2, 10):
        for size in range(1, min(k//2, len(dates)//2)+1):
            subsets = list(combinations(dates, size))
            check(len(subsets) == comb(len(dates), size), "subset count")
            for s, t in combinations(subsets, 2):
                d = sum(s)-sum(t)
                if d % k and k != 2:
                    continue
                if d < 0:
                    s, t, d = t, s, -d
                a = prod(c[i] for i in s)
                b = prod(c[i] for i in t)
                u = min(set(s) ^ set(t))
                check(order2(a-b*3**d) == clocks[u], "order at first difference")
                h = 3**(n*size) << ((clocks[n]-n)*size)
                check(max(a, b*3**d) < h, "power height")
                check(h < (1 << (k*(clocks[u]-1-order2(k)))), "criterion")
                g = gcd(a, b)
                check(not (kth_power(a//g, k) and kth_power(b//g, k)),
                      "raw power collision")
                tested += 1
                squares += int(k == 2)
    return tested, squares


def main():
    rng = Random(1737)
    totals = [0]*5
    for x in (1,3,7,27,31,97,6171,77031,230631,2**241-1):
        clocks, c = trajectory(x, 216)
        counts = (*binary_and_boxes(x, clocks, c, rng),
                  row_tails(clocks, c), *modular(clocks, c))
        totals = [a+b for a,b in zip(totals, counts)]
    print("box products, binary subsets, spacing pairs, modular pairs, square pairs")
    print(*totals)


if __name__ == "__main__":
    main()
