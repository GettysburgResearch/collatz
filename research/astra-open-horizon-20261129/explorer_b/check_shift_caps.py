"""Exact all-shift comparisons, agreeing-run divisibility and numerical thresholds."""
from fractions import Fraction
from math import gcd


def check_thresholds():
    a = Fraction(317, 200)
    assert 3**200 < 2**317 and 3**5 < 2**8 and 2**11 < 3**7
    assert 11**176 > 2**165 * 7**112 * 4**64
    assert sum(a**i for i in range(5)) < 16
    for n, log_bound, s in [(217_000_000_000, 38, 40), (2**100, 100, 132)]:
        assert sum(a**i for i in range(s + 1)) * (12 + 15*log_bound + a*s/2) < n
    print("exact entropy comparison and both integer thresholds passed")


def positive_necklaces(n):
    for word in range(1, 2**n):
        bits = tuple((word >> j) & 1 for j in range(n))
        if any(bits >= bits[h:] + bits[:h] for h in range(1, n)):
            continue
        delta = 2**n - 3**sum(bits)
        if delta <= 0:
            continue
        beta = 0
        for j, bit in enumerate(bits):
            if bit:
                beta = 3*beta + 2**j
        reduce_by = gcd(delta, beta)
        d, x = delta//reduce_by, beta//reduce_by
        phases = []
        for bit in bits:
            assert x % 2 == bit
            phases.append(x)
            x = (3*x + d)//2 if bit else x//2
        assert x == phases[0] and len(set(phases)) == n
        yield phases, d


def check_shift(phases, d, h):
    n = len(phases)
    mismatch = [(x - phases[(j+h) % n]) % 2 for j, x in enumerate(phases)]
    s = sum(mismatch)
    assert s and s % 2 == 0
    cap = 3**(s//2)
    for j, x in enumerate(phases):
        y = phases[(j+h) % n]
        assert y+d <= cap*(x+d) and x+d <= cap*(y+d)
        span = 0
        while not mismatch[(j+span) % n]:
            span += 1
        assert abs(x-y) % (2**span) == 0
        assert 2**span <= abs(x-y) < max(x+d, y+d)
    return s


def main():
    check_thresholds()
    cycles = shifts = order_two = 0
    for n in range(2, 15):
        for phases, d in positive_necklaces(n):
            cycles += 1
            for h in range(1, n):
                check_shift(phases, d, h)
                shifts += 1
                order_two += 2*h == n
    print(f"periods 2..14: {cycles} primitive positive rational cycles, "
          f"{shifts} shifts, {order_two} order-two shifts")


if __name__ == "__main__":
    main()
