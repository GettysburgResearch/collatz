"""Finite checks for the bounded consecutive prime-grandparent argument."""
from math import gcd, isqrt, lcm


def primes_through(limit):
    table = bytearray(b'\x01') * (limit + 1)
    table[0:2] = b'\x00\x00'
    for p in range(2, isqrt(limit) + 1):
        if table[p]:
            table[p * p::p] = b'\x00' * (1 + (limit - p * p) // p)
    return table


def odd_step(x):
    numerator = 3 * x + 1
    exponent = (numerator & -numerator).bit_length() - 1
    return numerator >> exponent, exponent


def steps(x, count):
    odds = 0
    for _ in range(count):
        if x % 2:
            x = (3 * x + 1) // 2
            odds += 1
        else:
            x //= 2
    return x, odds


def trace_to_one(x):
    visited = {x}
    while x != 1:
        x = (3 * x + 1) // 2 if x % 2 else x // 2
        assert x not in visited
        visited.add(x)
    return visited


def phi(n):
    remaining = n
    total = n
    p = 2
    while p * p <= remaining:
        if remaining % p == 0:
            total -= total // p
            while remaining % p == 0:
                remaining //= p
        p += 1
    if remaining > 1:
        total -= total // remaining
    return total


def verify_exact_rows():
    small_primes = primes_through(20)
    cases = 0
    for k in range(2, 10):
        period = lcm(18, *(p - 1 for p in range(3, k + 1) if small_primes[p]))
        raw = 4 + (k - 1) * period
        slope = 2 ** (raw + 1)
        intercepts = [(2**raw - 2**(2 + j * period) - 3) // 9 for j in range(k)]
        assert len(set(intercepts)) == k and min(intercepts) > 0
        for p in range(2, k + 1):
            if small_primes[p]:
                assert any(all((slope * n + c) % p for c in intercepts) for n in range(p))
        for v in range(1, 34):
            y = 18 * v + 1
            for j, c in enumerate(intercepts):
                x = slope * v + c
                parent, e2 = odd_step(x)
                target, e1 = odd_step(parent)
                assert e2 == 2 + j * period and e1 + e2 == raw
                assert target == y and steps(x, raw) == (y, 2)
                assert 9*x + 2**e2 + 3 == 2**raw * y
                cases += 1
    return cases


def verify_binary_densities():
    checks = 0
    for g in range(1, 15):
        for c in range(1, 8):
            if gcd(g, c) != 1:
                continue
            for d in range(1, 31):
                nu = gcd(2, d)
                if nu != (1 if g % 2 == 0 else 2) or d % 4 == 0:
                    continue
                for q in (2, 4, 8, 16):
                    joined = lcm(q, d)
                    assert joined == d * q // nu
                    assert phi(g*joined) == phi(g*d) * (q//nu)
                    for a in range(d):
                        lifts = [n for n in range(a, joined, d)]
                        residues = {n % q for n in lifts}
                        assert residues == {r for r in range(q) if (a-r) % nu == 0}
                        assert all((gcd(g*n+c, g*joined) == 1) ==
                                   (gcd(g*a+c, g*d) == 1) for n in lifts)
                        checks += len(lifts)
    return checks


def verify_consecutive_banks():
    # The smaller lawful pair e2=2,8 works here; the all-small-prime period in
    # the theorem is for arbitrary k, and is separately verified above.
    stop = 4000
    prime = primes_through(2048 * stop + 113)
    pairs = consecutive = visits_seven = misses_seven = 0
    for v in range(1, stop + 1):
        low, high = 2048*v + 85, 2048*v + 113
        if not (prime[low] and prime[high]):
            continue
        pairs += 1
        if any(prime[low+1:high]):
            continue
        consecutive += 1
        y = 18*v + 1
        assert steps(low, 10) == steps(high, 10) == (y, 2)
        first = trace_to_one(low)
        second = trace_to_one(high)
        assert y in first and y in second
        if 7 in trace_to_one(y):
            assert 7 in first and 7 in second
            visits_seven += 1
        else:
            assert 7 not in first and 7 not in second
            misses_seven += 1
    assert min(visits_seven, misses_seven) > 0
    return pairs, consecutive, visits_seven, misses_seven


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('run with assertions enabled')
    print('two-step ordinary inverse rows and raw clocks:', verify_exact_rows())
    print('compatible binary progression lifts and prime-unit densities:', verify_binary_densities())
    print('finite prime pairs, consecutive pairs, visiting seven, missing seven:', verify_consecutive_banks())
