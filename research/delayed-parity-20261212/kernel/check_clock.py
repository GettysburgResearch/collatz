"""Finite exact clock, lifting and binomial-shift checks."""
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import comb


def check(condition):
    if not condition:
        raise AssertionError("clock control failed")


def stop(r, k, p):
    t = 0
    while k or p % 2 == 0:
        if p % 2:
            p += 3**(r-1)
            r -= 1
            k -= 1
        p //= 2
        t += 1
    return t, p


def sampled():
    counts = numerator_count = inverse_count = 0
    for r in range(1, 6):
        for k in range(1, r+1):
            d = 3**(r-k)
            for power in range(2):
                width = 3**r // 2**power
                raw = Counter()
                first_half = Counter()
                for p in range(1, width+1):
                    t, v = stop(r, k, p)
                    raw[t, v] += 1
                    tm, vm = stop(r, k//2, p)
                    te, ve = stop(r-k//2, k-k//2, vm)
                    first_half[tm+te, ve] += 1
                    numerator_count += 1
                check(first_half == raw)
                via = Counter()
                # Direct inverse enumeration on all elapsed times with
                # positive direct mass. The total mass check rules out others.
                for t in sorted({t for t, v in raw}):
                    offsets = set()
                    for ones in combinations(range(t), k):
                        offset = sum(2**(t-1-i)*3**j for j, i in enumerate(ones))
                        check(offset not in offsets)
                        offsets.add(offset)
                        inverse_count += 1
                        low = d*offset // 2**t
                        high = (width+d*offset) // 2**t
                        for v in range(low+1, high+1):
                            if v % 2:
                                p = 2**t*v - d*offset
                                check(stop(r, k, p) == (t, v))
                                via[t, v] += 1
                check(raw == via)
                counts += 1
    return counts, numerator_count, inverse_count


def exact_binomials():
    def prob(t, q):
        if t < 0 or not 0 <= q <= t:
            return Fraction(0)
        return Fraction(comb(t, q), 2**t)

    count = 0
    for k in range(1, 41):
        for t in range(100):
            check(2*prob(t, k)-prob(t-1, k) == prob(t-1, k-1))
            check(prob(t, k-1)-prob(t, k) == 2*(prob(t+1, k)-prob(t, k)))
            count += 2
    return count


if __name__ == "__main__":
    print(dict(sampled=sampled(), shifts=exact_binomials()))
