"""Small exact integer checks for LOOPS, with p=1/3."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product


def words(n):
    for w in product((0, 1), repeat=n):
        k = sum(w)
        d = sum(bit*2**i*3**sum(w[i+1:]) for i, bit in enumerate(w))
        x = (-pow(3, -k, 2**n)*d) % 2**n
        weight = 2**(n-k)  # denominator 3**n
        yield w, k, d, x, weight


def collision(mass, half, modulus=0):
    """Unnormalized equal-sum count, optionally modulo modulus."""
    counts = Counter({0: 1})
    for _ in range(half):
        new = Counter()
        for x, p in counts.items():
            for y, q in mass.items():
                z = (x+y) % modulus if modulus else x+y
                new[z] += p*q
        counts = new
    return sum(v*v for v in counts.values())


def evaluate(n, degree, previous):
    half = degree//2
    factor = F(2**n, 3**(n*degree))
    full = Counter()
    suffix = [Counter() for _ in range(n+1)]
    source = defaultdict(Counter)
    numerators = defaultdict(Counter)
    for w, k, d, x, weight in words(n):
        full[x] += weight
        for l in range(1, n+1):
            if 5*sum(w[-l:]) >= 3*l:
                suffix[l][x] += weight
        source[k][x] += weight
        numerators[k][d] += weight

    m = factor*collision(full, half, 2**n)
    b = []
    for k in range(n+1):
        values = numerators[k]
        equal = collision(values, half)
        congruent = collision(values, half, 2**n)
        assert congruent == collision(source[k], half, 2**n)
        max_carry = half*max(values)//2**n
        assert equal <= congruent <= (1+2*max_carry)*equal
        b.append(factor*equal)
    assert sum(b) <= m

    for l in range(1, n+1):
        sub = list(words(l))
        high = [mass for w, k, d, x, mass in sub if 5*k >= 3*l]
        suffix_factor = F(2**l*sum(high)**(degree-1)*max(high),
                          3**(l*degree))
        restricted = factor*collision(suffix[l], half, 2**n)
        assert restricted <= previous[n-l][0]*suffix_factor
    return m, sum(b), b


def main():
    for degree in (2, 4, 6):
        previous = []
        for n in range(8):
            previous.append(evaluate(n, degree, previous))
        for n, (m, b, grades) in enumerate(previous):
            for l in range(n+1):
                pm, pb, pg = previous[l]
                sm, sb, sg = previous[n-l]
                assert m <= pm*sm and b >= pb*sb
                for j, bj in enumerate(pg):
                    for k, bk in enumerate(sg):
                        assert grades[j+k] >= bj*bk
    print("checked loop, carry and suffix inequalities through 7 bits, D=2,4,6")


if __name__ == "__main__":
    main()

