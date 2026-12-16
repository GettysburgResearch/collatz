"""Small exact tests for RECORD.md. No floating-point comparisons."""

from collections import Counter
from fractions import Fraction
from math import comb


def trit_collision(k=8, cutoff=64):
    # Upper bounds on probabilities for iid gaps of parameter 1/3.
    vector, denominator = [1], 1
    scale = 3**cutoff
    terms = [(2**a, 2**(a - 1)*3**(cutoff - a)) for a in range(1, cutoff + 1)]
    for _ in range(k):
        previous = len(vector)
        layer = []
        for z in range(3*previous):
            value = (2**cutoff)*denominator
            if z % 3:
                for factor, weight in terms:
                    y, remainder = divmod(factor*z - 1, 3)
                    if not remainder:
                        value += weight*vector[y % previous]
            layer.append(value)
        denominator *= scale
        vector = layer
    norm = Fraction(3**k*sum(t*t for t in vector), denominator**2)
    assert k == 8 and norm < Fraction(1858, 1000)
    assert 1858**5 < 3**3 * 1000**5 and 3**120 < 2**191
    print('depth', k, 'collision upper bound (display)', float(norm))


def record(word):
    q = 0
    for t, bit in enumerate(reversed(word), 1):
        q += bit
        if 2**t < 3**q:
            return False
    return True


def orbit(x, length):
    bits = []
    for _ in range(length):
        b = x % 2
        bits.append(b)
        x = ((3*x + 1) if b else x)//2
    return x, bits


def audit_words(depth=14):
    checked = 0
    for t in range(1, depth+1):
        counts = Counter()
        prefixes = Counter()
        for value in range(2**t):
            word = [(value >> i) & 1 for i in range(t)]
            if not record(word):
                continue
            q = sum(word)
            checked += 1
            residue, intercept = 3**q, 0
            for i, bit in enumerate(word):
                intercept = 3**bit*intercept + bit*2**i
            z = intercept*pow(2**t, -1, residue) % residue + (q+2)*residue
            x, r = divmod(2**t*z - intercept, residue)
            assert not r and x > 0 and orbit(x, t) == (z, word)
            assert 0 <= 3*(2**t*z - residue*x) <= q*2**t
            counts[q, z] += 1
            q1 = 0
            for s, bit in enumerate(word, 1):
                q1 += bit
                if 2**(2*s)*residue >= 2**t*3**(2*q1):
                    break
            assert record(word[:s]) and record(word[s:])
            prefixes[q, z, s, q1] += 1
        for (q, z), n in counts.items():
            assert (n-1)*3**(q+1) <= q*2**t
        for (q, z, s, q1), n in prefixes.items():
            assert n*3**(q+1) <= comb(s, q1)*(3**(q+1) + q*2**(t-s))
    print('record words through depth', depth, checked)


if __name__ == '__main__':
    audit_words()
    trit_collision()
