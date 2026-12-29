"""Finite checks for Moderate, Profile, Records, and Curvature.

Enumerate genuine shortcut parity words. Check the forward cut, the
inverse gap blocks, their weight loss and the power-sum identity.
No large-deviation estimate is certified by these checks.
"""

from fractions import Fraction
from math import exp, log, log2


def shortcut(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def inverse(y, g):
    x, r = divmod((y << g) - 1, 3)
    assert r == 0 and x > 0 and x % 2
    return x


def invtape(bits):
    gaps = []
    carry = 0
    for odd in reversed(bits):
        carry += 1
        if odd:
            gaps.append(carry)
            carry = 0
    return gaps, carry


def blocks(gaps, cutoff):
    """Use rational maxima/minima of 2^S / 3^j, never rounded logs."""
    i = 0
    while len(gaps) - i >= cutoff:
        ratios = [Fraction(1)]
        for g in gaps[i:]:
            ratios.append(ratios[-1] * (1 << g) / 3)
        assert min(ratios) >= 1
        j = min(range(cutoff, len(ratios)), key=lambda k: (ratios[k], -k))
        assert all(v >= ratios[j] for v in ratios[cutoff:])
        yield gaps[i : i + j]
        i += j


def max_dense(bits, cutoff):
    best = [0]
    for j in range(1, len(bits) + 1):
        best.append(best[-1])
        for i in range(j + 1 - cutoff):
            if 7 * sum(bits[i:j]) >= 4 * (j - i):
                best[-1] = max(best[-1], best[i] + j - i)
    return best[-1]


def check_cuts(length=13):
    s = 1.08
    psi = log(2**s - 1) - (s - 1) * log(3)
    assert 0 < psi < s * (1.75 * log(2) - log(3))
    seen = set()
    clipped = 0
    for x in range(1 << length, 2 << length):
        states, bits, ratios = [x], [], [Fraction(1)]
        for _ in range(length):
            bits.append(states[-1] % 2)
            states.append(shortcut(states[-1]))
            ratios.append(ratios[-1] * 2 / (3 if bits[-1] else 1))
        seen.add(tuple(bits))
        k = max(range(length + 1), key=ratios.__getitem__)
        assert 0 <= states[k] - x / ratios[k] <= Fraction(k, 2)
        assert min(states[k:]) >= states[k]
        gaps, e = invtape(bits[:k])
        assert sum(gaps) + e == k
        assert len(gaps) == sum(bits[:k])
        v = states[k]
        for g in gaps:
            v = inverse(v, g)
        assert (v << e) == x
        rev = [d for g in gaps for d in [0] * (g - 1) + [1]]
        assert rev + [0] * e == bits[:k][::-1]
        for m in (2, 3, 4):
            loss = 0
            for block in blocks(gaps, m):
                j, cost = len(block), sum(block)
                logmass = j * log(3 * (2**s - 1)) - s * cost * log(2)
                if logmass > 0:
                    assert 4 * cost < 7 * j
                    loss += logmass
                    clipped += 1
            assert loss <= psi * max_dense(bits[:k], m) + 1e-12
    assert len(seen) == 1 << length
    assert clipped > 0
    return len(seen), clipped


def check_inverse(n=4, maximum=14):
    forward = {}
    for x in range(1, 1 << (maximum + 1), 2):
        v, count, correction, gapword = x, 0, Fraction(x), []
        for _ in range(n):
            correction *= Fraction(3 * v + 1, 3 * v)
            v = 3 * v + 1
            g = (v & -v).bit_length() - 1
            gapword.append(g)
            v >>= g
            count += g
            if count > maximum:
                break
        if count <= maximum and v <= 21:
            assert correction == Fraction(v << count, 3**n)
            forward[v, tuple(gapword[::-1])] = x

    backward = {}

    def visit(y, u, depth, budget, prefix):
        if not depth:
            backward[y, prefix] = u
            return
        for g in range(1, budget - depth + 2):
            if (u << g) % 3 == 1:
                visit(y, inverse(u, g), depth - 1, budget - g, prefix + (g,))

    for y in range(1, 22, 2):
        visit(y, y, n, maximum, ())
    assert forward == backward
    return len(forward)


def check_records(length=12):
    """Visit every first positive half-step record, including nonunits."""
    L, D, G = log(2), log(3), log(4 / 3)
    total = adjusted = 0
    for x in range(1 << length, 2 << length):
        value, odds, ratio, maximum, record = x, 0, Fraction(1), Fraction(1), 0
        for i in range(1, 1025):
            if value == 1:
                break
            odds += value % 2
            ratio *= Fraction(2, (3 if value % 2 else 1))
            value = shortcut(value)
            if i - 2 * odds > record:
                total += 1
                record += 1
                assert i - 2 * odds == record
                assert ratio > maximum
                correction = float(ratio * value / x)
                assert 1 <= correction <= exp((1 + log(i)) / 3)
                assert i * G / 2 + D * record / 2 <= log(x) + (1 + log(i)) / 3
                run = (value & -value).bit_length() - 1
                z = value >> run
                if z % 3 == 0:
                    assert odds == 0
                    adjusted += 1
                    g = ((3 * z + 1) & -(3 * z + 1)).bit_length() - 1
                    assert i + run + g <= log2(x) + 2
                    assert ((3 * z + 1) >> g) % 3 != 0
            maximum = max(maximum, ratio)
        assert value == 1
    assert adjusted > 0
    return total, adjusted


def check_coefficients():
    L, D, G = log(2), log(3), log(4 / 3)
    for c in (1.5, 2.5, 5.0, 2 / G - 1e-3, 2 / G + 1e-3, 7.1):
        a = c * D / (c * L - 1)
        s = log2(a / (a - 1))
        entropy = a * log(a) - (a - 1) * log(a - 1)
        rate = (entropy - D) / (a * L - D)
        psi = log(exp(s * L) - 1) - (s - 1) * D
        assert abs(rate - (s - psi * (c * L - 1) / D)) < 1e-12
        t = c - 2 / G
        if abs(t) < 0.01:
            assert abs((1 - rate) / t**2 - G**3 / (4 * D**2)) < 1e-6


def check_record_rates():
    L, D = log(2), log(3)
    for b in (0.12, 0.20, 0.29, 0.40, 0.48):
        left, right = 0.0, 1.0
        for _ in range(100):
            s = (left + right) / 2
            if b * log(2**s - 1) < (s - 1) * L:
                left = s
            else:
                right = s
        s0 = (left + right) / 2
        rate = (1 - s0) * L / b
        assert abs(exp(b * rate) * (1 + exp(-rate)) - 2) < 1e-12
        p0 = 1 - 2 ** (-s0)
        transition = (b - p0) / (L - p0 * D)
        assert 0 < (b - p0) / L < transition < b / L
        for rho in (transition, (transition + b / L) / 2):
            c = (1 - D * rho) / (L - D * b)
            p = (L - 1 / c) / D
            assert 0 < p <= p0 + 1e-12
            entropy = -p * log(p) - (1 - p) * log(1 - p)
            exponent = (entropy - D * p) / (L - D * p)
            assert exponent <= 1 - rate * rho + 1e-12
            if rho == transition:
                assert abs(exponent - (1 - rate * rho)) < 1e-12


if __name__ == "__main__":
    print("Parity words, clipped blocks:", check_cuts())
    print("Forward/inverse identities:", check_inverse())
    print("Record times, nonunit adjustments:", check_records())
    check_coefficients()
    check_record_rates()
    print("Rate identities: OK")
