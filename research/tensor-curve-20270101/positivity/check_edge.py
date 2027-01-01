"""Bounded integer checks of the identities used in Edge.md."""

from fractions import Fraction as F
from itertools import combinations
from math import comb
from random import Random


def launch(bits):
    s = len(bits)
    assert bits[0] == 1
    m = 2**(s+1)
    total = 2**s
    r = 0
    for j, b in enumerate(bits):
        r += b
        total -= b * 2**j * pow(3, -r, m)
    return total % m


def verify_word(bits):
    x = launch(bits)
    assert x % 2
    for b in bits:
        assert x % 2 == b
        x = (3**b*x+b)//2
    assert x % 2


def launch_checks():
    words, orientations = 0, 0
    for s in range(1, 14):
        modulus = 2**(s+1)
        for n in range(1, s+1):
            seen = set()
            for ones in combinations(range(1, s), n-1):
                bits = [1]+[0]*(s-1)
                for i in ones:
                    bits[i] = 1
                x = launch(bits)
                seen.add(x)
                verify_word(bits)
                words += 1
                for j in range(1, s-1, 2):
                    if bits[j:j+2] != [1, 0]:
                        continue
                    other = bits.copy()
                    other[j:j+2] = [0, 1]
                    # The phases of the two orientations differ by the
                    # claimed character, so their mean has cosine modulus.
                    exponent = sum(bits[:j])+1
                    assert (x-launch(other)) % modulus == (
                        2**j * pow(3, -exponent, modulus) % modulus
                    )
                    orientations += 1
            assert len(seen) == comb(s-1, n-1)
    return words, orientations


def valuation(x, p):
    assert x
    exponent = 0
    while x % p == 0:
        x //= p
        exponent += 1
    return exponent


def center(h, a, q):
    modulus = 2**a
    odd = 3**q
    g = (-h*pow(odd, -1, modulus)) % modulus
    assert g*2 != modulus
    if 2*g > modulus:
        g -= modulus
    return odd*g


def trace_checks():
    rng = Random(831695)
    transitions, retained, recovered, rounded = 0, 0, 0, 0
    for trial in range(220):
        pairs, end = 72, 9
        s = 2*pairs+end*2
        p = rng.choice([F(1, 2), F(5, 8), F(2, 3)])
        bits = [1]+[int(rng.randrange(p.denominator) < p.numerator)
                    for _ in range(s-1)]
        h = rng.randrange(1, 2**s, 2)
        a = [s+1-(end+2*i) for i in range(pairs+1)]
        q = [sum(bits[:end+2*i]) for i in range(pairs+1)]
        # Some exact long returns to exercise actual rounding.
        if trial % 5 == 0:
            idx = rng.randrange(6, 20)
            h = 2**a[idx]-3**q[idx+20]
        u = [center(h, aa, qq) for aa, qq in zip(a, q)]
        z = []
        for i in range(pairs):
            assert (u[i]+h) % 2**a[i] == 0 and u[i] % 3**q[i] == 0
            k, r = divmod(u[i+1]-u[i], 2**a[i+1]*3**q[i])
            assert r == 0 and abs(k) <= 6
            if k:
                assert any(20*abs(u[j]) > 2**a[j]*3**q[j] for j in (i, i+1))
            z.append(k)
            transitions += 1
        last = {x: i for i, x in enumerate(u)}
        trace = []
        v = [u[0]]
        while v[-1] != u[-1]:
            t = last[v[-1]]
            assert z[t]
            trace.append(t)
            v.append(u[t+1])
        assert len(set(v)) == len(v)
        retained += len(trace)
        for i, t in enumerate(trace):
            difference = v[i+1]-v[i]
            assert valuation(difference//z[t], 2) == a[t+1]
            assert valuation(difference//z[t], 3) == q[t]
            if i == 0:
                continue
            prev = trace[i-1]
            d = t-prev
            level = d.bit_length()-1
            M = 2**max(0, level-3)
            aa = a[prev+1]//M*M
            qq = q[t]//M*M
            assert u[prev+1] == u[t] == v[i]
            assert 2*abs(v[i]) < 2**aa * 3**qq
            assert center(h, aa, qq) == v[i]
            recovered += 1
            rounded += int(M > 1)
    assert rounded
    return transitions, retained, recovered, rounded


if __name__ == "__main__":
    words, pairs = launch_checks()
    transitions, retained, recovered, rounded = trace_checks()
    print(f"Words {words}, mixed orientations {pairs}")
    print(f"Transitions {transitions}, retained {retained}")
    print(f"Reconstructed centers {recovered}, including rounded {rounded}")
