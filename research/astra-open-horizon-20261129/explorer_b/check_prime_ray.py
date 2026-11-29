"""Exact finite checks for word swaps, the prime pair sieve inputs, and ray weights."""
from collections import Counter
from fractions import Fraction
from itertools import combinations


def step(n):
    return (3*n+1)//2 if n & 1 else n//2


def word_data(bits, length):
    grade = 0
    intercept = 0
    for i in range(length):
        if bits >> i & 1:
            grade += 1
            intercept = 3*intercept + (1 << i)
    return grade, intercept


def word_checks():
    swaps = forms = local = 0
    for t in range(1, 13):
        seen = set()
        for r in range(1 << t):
            x, bits = r, 0
            for i in range(t):
                bits |= (x & 1) << i
                x = step(x)
            assert bits not in seen
            seen.add(bits)
            j, B = word_data(bits, t)
            assert (1 << t)*x - 3**j*r == B
            forms += 1
            for i in range(0, t-1, 2):
                if bits >> i & 3 != 1:
                    continue
                jj, B_new = word_data(bits ^ (3 << i), t)
                later = (bits >> (i+2)).bit_count()
                assert jj == j and B_new-B == (1 << i)*3**later
                swaps += 1
            if not r % 2:
                continue
            assert 0 < B < 3**t and x % 3
            for ell in [2, 3, 5, 7, 11]:
                roots = sum(((1 << t)*m+r)*(3**j*m+x) % ell == 0 for m in range(ell))
                assert roots == (1 if ell in (2, 3) or B % ell == 0 else 2)
                local += 1
    print('affine forms', forms, 'exact pair swaps', swaps, 'local root counts', local)


def prime_table(top):
    isprime = bytearray([1]) * (top + 1)
    isprime[:2] = b'\0\0'
    for p in range(2, int(top**0.5)+1):
        if isprime[p]:
            isprime[p*p:top+1:p] = b'\0' * ((top-p*p)//p+1)
    return isprime


def finite_rays():
    limit = 8192
    primes = prime_table(limit)
    checks = cuts = 0
    for a in [5, 7, 11]:
        paths = []
        masses = Counter()
        for n in range(1, limit, 2):
            if n % 3 == 0:
                continue
            x, path = n, []
            while x not in (a, 1):
                path.append(x)
                x = 3*x+1
                x //= x & -x
            if x != a:
                continue
            path.append(a)
            paths.append(path)
            masses.update(path)
        targets = {p for p in masses if 31 < p <= 191 and primes[p]}
        visits = Counter()
        coefficients = {p: Fraction(1, p*masses[p]) for p in targets}
        observed_second = Fraction()
        first_cut = Counter()
        for path in paths:
            ordered = [x for x in path if x in targets]
            observed_second += sum((coefficients[p] for p in ordered), Fraction())**2
            visits.update(ordered)
            visits.update(combinations(ordered, 2))
            if ordered:
                first_cut[ordered[-1]] += 1
        predicted_second = sum((masses[p]*coefficients[p]**2 for p in targets), Fraction())
        for ordered_pair, m in visits.items():
            if not isinstance(ordered_pair, tuple):
                assert m == masses[ordered_pair]
                continue
            p, q = ordered_pair
            assert m == masses[p]
            predicted_second += 2 * Fraction(1, p*q*masses[q])
            checks += 1
        assert observed_second == predicted_second
        for p, m in first_cut.items():
            assert m == masses[p]
            cuts += 1
    print('ordinary empirical ordered-pair cancellations', checks, 'first-cut cylinders', cuts)


if __name__ == '__main__':
    word_checks()
    finite_rays()
