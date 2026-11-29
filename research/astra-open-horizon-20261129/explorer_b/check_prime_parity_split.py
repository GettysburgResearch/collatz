"""Finite integer replay of the dyadic transfer identities. No analytic estimates."""
from collections import Counter
from math import isqrt


def path(n, length):
    bits = []
    states = [n]
    for _ in range(length):
        bit = n % 2
        bits.append(bit)
        n = (3*n+1)//2 if bit else n//2
        states.append(n)
    return tuple(bits), states


def verify_level(k):
    s, r = (k+1)//2, k//2
    modulus, high, period = 2**k, 2**s, 2**r
    if k == 2:
        order, kappa = 2, 1
        logs = {1: 0, 3: 1}
    else:
        order = 2**(k-2)
        logs = {}
        unit = 1
        for logarithm in range(order):
            logs[unit] = logs[-unit % modulus] = logarithm
            unit = 5*unit % modulus
        assert len(logs) == modulus//2 and unit == 1
        scale = order//period
        assert logs[1+high] % scale == 0
        kappa = logs[1+high]//scale
    assert kappa % 2 == 1
    fibres = Counter()
    seen_words = set()
    lifts = 0
    for c in range(1, high, 2):
        prefix, start = path(c, s)
        grade, offset = sum(prefix), start[-1]
        freq = kappa * pow(c * 3**grade, -1, period) % period
        fibres[grade, freq] += 1
        for j in range(period):
            n = c+high*j
            word, states = path(n, k)
            assert word[:s] == prefix
            assert states[s] == offset+3**grade*j
            assert (logs[n]-logs[c]) % order == (
                (order//period)*kappa*pow(c, -1, period)*j % order
            )
            assert (logs[n]-logs[c]) % order == (
                (order//period)*freq*(states[s]-offset) % order
            )
            seen_words.add(word)
            lifts += 1
    assert len(seen_words) == modulus//2
    assert max(fibres.values()) <= 2**(s-r)
    return lifts


def verify_descent(t):
    scale = 2**((3*t+1)//2)
    survivors = 0
    for c in range(1, 2**t, 2):
        n = scale+c
        bits, states = path(n, t)
        q, numerator = 0, 0
        alive = True
        for j, bit in enumerate(bits, 1):
            numerator = 3*numerator+2**(j-1) if bit else numerator
            q += bit
            assert 2**j*states[j] == 3**q*n+numerator
            assert numerator <= 2**(j-q)*(3**q-2**q)
            assert (states[j] >= n) == (3**q > 2**j)
            alive &= states[j] >= n
        survivors += alive
    return survivors


def prime_octave_demo(x, t):
    sieve = bytearray([1])*(2*x+1)
    sieve[:2] = bytes(2)
    for p in range(2, isqrt(2*x)+1):
        if sieve[p]:
            sieve[p*p::p] = bytes(1+(2*x-p*p)//p)
    def counts(bits):
        return sum(bits[:t//2]), sum(bits[t//2:])
    prime_counts = Counter(counts(path(p, t)[0]) for p in range(x+1, 2*x+1) if sieve[p])
    fair_counts = Counter(counts(path(c, t)[0]) for c in range(1, 2**t, 2))
    primes, fair = sum(prime_counts.values()), sum(fair_counts.values())
    twice_tv_num = sum(
        abs(prime_counts[key]*fair-fair_counts[key]*primes)
        for key in prime_counts.keys() | fair_counts.keys()
    )
    return primes, twice_tv_num, 2*primes*fair


if __name__ == '__main__':
    levels = range(2, 15)
    print('dyadic levels 2..14, exact affine/character lifts:', sum(map(verify_level, levels)))
    print('fair odd-source first-descent survivors for t=2..14:', list(map(verify_descent, levels)))
    x, t = 2**19, 12
    primes, tv_num, tv_den = prime_octave_demo(x, t)
    print(f'illustrative prime octave ({x},{2*x}], t={t}, primes={primes}, '
          f'two-block TV={tv_num}/{tv_den}')
