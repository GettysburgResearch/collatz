"""Finite exact checks for Towers.md. No external packages."""

from fractions import Fraction as F
from itertools import product
from random import Random


def bit_words(length):
    for w in range(2**length):
        yield [(w >> j) & 1 for j in range(length)]


def phase(bits, theta):
    count, total = 0, 0
    for i, bit in enumerate(bits):
        count += bit
        if bit:
            total += 2**i * theta[count]
    return total % 1


def dyadic():
    checks = 0
    for r in range(1, 7):
        m = 2**r
        for numerator in range(1, m, 2):
            theta = [F(numerator*pow(3, -q, m) % m, m) for q in range(r+4)]
            for bits in bit_words(r+3):
                value = phase(bits, theta)
                assert value == phase(bits[:r], theta)
                bits[r-1] ^= 1
                assert (phase(bits, theta)-value) % 1 == F(1, 2)
                checks += 1
    return checks


def tower(h, s, q):
    modulus = 3**q
    return F(h*pow(2, -s, modulus) % modulus, modulus)


def composition_checks():
    checks = 0
    for n in range(1, 5):
        for gaps in product(range(1, 5), repeat=n):
            s = sum(gaps)
            bits = [0]*s
            sums = [sum(gaps[:j+1]) for j in range(n)]
            for u in sums:
                bits[s-u] = 1
            for m in range(4):
                modulus = 3**(m+n)
                z = sum(3**j * pow(2, -u, modulus) for j, u in enumerate(sums))
                for h in (1, 2, -17, 2**s):
                    theta = [tower(h, s, m+q) for q in range(n+1)]
                    assert phase(bits, theta) == F(h*z % modulus, modulus)
                    if h == 2**s:
                        real = sum(F(3**j, 2**u) for j, u in enumerate(sums))
                        assert phase(bits, theta) == (h*real/modulus) % 1
                    checks += 1
    return checks


def centered(x):
    return (x+F(1, 2)) % 1-F(1, 2)


def valuation_two(x):
    assert x and x.denominator & (x.denominator-1) == 0
    a = abs(x.numerator)
    return (a & -a).bit_length()-x.denominator.bit_length()


def quiet_checks():
    rng = Random(27573)
    checks, pairs, skip_checks = 0, 0, 0
    for _ in range(800):
        length = 64
        m, h = 8, 3*rng.randint(1, 10**11)+1
        bits = [rng.randrange(2) for _ in range(length)]
        counts = [0]
        for bit in bits:
            counts.append(counts[-1]+bit)
        theta = [tower(h, length, m+q) for q in range(counts[-1]+1)]
        v = [centered(2**i*theta[q]) for i, q in enumerate(counts)]
        for stride in (1, 2):
            intervals = []
            start = None
            for i in range(0, len(v), stride):
                if abs(v[i]) <= F(1, 20):
                    if start is None:
                        start = i
                    if i+stride < len(v):
                        continue
                    end = i
                elif start is not None:
                    end = i-stride
                else:
                    continue
                a, b, start = start, end, None
                if b <= a:
                    continue
                q = counts[b]
                dyad = (theta[q]-v[b]/2**b) % 1
                assert (2**a*dyad).denominator == 1
                const = 3**(m+q)*v[b]/2**b
                for j in range(a, b+1, stride):
                    assert const == 3**(m+counts[j])*v[j]/2**j
                assert valuation_two(const) >= -a
                intervals.append((a, b, const))
                checks += 1
                skip_checks += int(stride == 2)
            if stride != 1:
                continue
            for (_, b, c), (a2, b2, d) in zip(intervals, intervals[1:]):
                # Test the precise size premise used for separated runs.
                if 3**(counts[b2]-counts[b]) > 2**(b2-b):
                    continue
                if c == d:
                    continue
                assert ((c-d).numerator % 3**(m+counts[b])) == 0
                assert valuation_two(d) < -b and valuation_two(d) >= -a2
                pairs += 1
    assert checks and skip_checks and pairs
    return checks, pairs


if __name__ == "__main__":
    # Linear source range beta²/(1+2 beta) exceeds 0.044.
    lower = F(400, 317)-1
    assert lower**2/(1+2*lower) > F(44, 1000)
    assert 3**200 < 2**317  # log_2(3) < 1.585
    assert F(9, 10)-F(317, 200)*F(52, 100) > F(75, 1000)
    assert F(9, 10)-F(1, 16) > F(317, 200)*F(51, 100)*F(9, 10)
    assert F(9+4, 20) < 1
    assert F(75, 1000)-F(3, 200) == F(6, 100)
    print(f"Sign flips {dyadic()}, reversed compositions {composition_checks()}")
    quiet, pairs = quiet_checks()
    print(f"Quiet intervals {quiet}, dyadic valuation comparisons {pairs}")
