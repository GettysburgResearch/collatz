"""Exact finite checks for the prime arguments. No asymptotic claim."""

from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import product
from math import gcd, prod

from check_slopes import order_two, path, require


@lru_cache(None)
def prime_factors(n):
    factors = []
    d = 2
    while d * d <= n:
        if n % d == 0:
            factors.append(d)
            while n % d == 0:
                n //= d
        d += 1
    return tuple(factors + ([n] if n > 1 else []))


def divisors(n):
    return [d for d in range(1, n + 1) if n % d == 0]


def mobius(n):
    primes = prime_factors(n)
    return (-1) ** len(primes) if prod(primes) == n else 0


def phi(n):
    for p in prime_factors(n):
        n -= n // p
    return n


def peeling():
    # For each rational slope and precision l, project the low g bits
    # to l bits and compare with an independent reduced-residue count.
    histograms = lifts = 0
    for den in range(1, 40, 2):
        residues = [r for r in range(den) if gcd(r, den) == 1]
        for c in range(-40, 41, 2):
            if not c or gcd(c, den) != 1:
                continue
            g = order_two(c)
            for b in (Fraction(-7, 3), Fraction(2, 5)):
                def rounded(k):
                    return (Fraction(k, den) + b) // 1

                for ell in range(g + 1):
                    q = 1 << ell
                    got = Counter(rounded(c*r) % q for r in residues)
                    expected = Counter(rounded(q*r) % q for r in residues)
                    require(got == expected, ("projection", den, c, b, ell))
                    histograms += 1
                for r in residues:
                    for h in (-3, 5):
                        w = rounded(c*r) % (1 << g)
                        a, grade, _ = path(w+h, g)
                        for j in (0, 1, 7):
                            z = rounded(c*(r+den*j))
                            y, grade2, _ = path(z+h, g)
                            require(grade == grade2 and
                                    y == a + 3**grade * (z // (1 << g)),
                                    ("peel", den, c, r, h, j))
                            lifts += 1
    return histograms, lifts


def sieve():
    # Check the Selberg weights and main quadratic form exactly.
    rows = 0
    for q in range(1, 33):
        for z in range(2, 25):
            ds = [r for r in range(1, z+1) if mobius(r) and gcd(q, r) == 1]
            total = sum(Fraction(1, phi(d)) for d in ds)
            y = {d: Fraction(mobius(d), phi(d)) / total for d in ds}
            weights = {d: d * sum(mobius(r//d)*y[r] for r in ds if r%d == 0)
                       for d in ds}
            quadratic = sum(weights[d]*weights[e]*gcd(d, e)/(d*e)
                            for d, e in product(ds, repeat=2))
            require(weights[1] == 1 and quadratic * total == 1,
                    ("sieve", q, z))
            harmonic = sum(Fraction(1, i) for i in range(1, z+1))
            require(harmonic * phi(q) <= q * total, ("sieve lower", q, z))
            rows += 1
    return rows


def vaughan():
    # Test coefficient by coefficient, treating log(p) as a formal
    # independent symbol for each prime.
    rows = 0
    for n in range(1, 2049):
        ds = divisors(n)
        for cutoff in (2, 3, 7):
            for p in prime_factors(n):
                def lam(k):
                    return int(prime_factors(k) == (p,))

                def exponent(k):
                    power = 0
                    while k % p == 0:
                        k //= p
                        power += 1
                    return power

                result = lam(n) if n <= cutoff else 0
                for d in ds:
                    md = mobius(d)
                    if not md:
                        continue
                    if d <= cutoff:
                        result += md * exponent(n//d)
                    for l in ds:
                        if n % (l*d):
                            continue
                        if d <= cutoff and l <= cutoff:
                            result -= md * lam(l)
                        if d > cutoff and l > cutoff:
                            result += md * lam(l)
                require(result == lam(n), ("Vaughan", n, p, cutoff))
                rows += 1
    return rows


def divide_monic(numerator, denominator):
    require(denominator[-1] == 1, "non-monic divisor")
    v = numerator[:]
    deg = len(denominator) - 1
    quotient = [0] * max(0, len(v) - deg)
    for j in reversed(range(len(quotient))):
        quotient[j] = v[j+deg]
        for k, c in enumerate(denominator):
            v[j+k] -= c * quotient[j]
    return quotient, v[:deg]


@lru_cache(None)
def cyclotomic(b):
    p = [-1] + [0]*(b-1) + [1]
    for d in divisors(b)[:-1]:
        p, remainder = divide_monic(p, cyclotomic(d))
        require(not any(remainder), ("cyclotomic", b, d))
    return p


def real_characters(modulus):
    factors = prime_factors(modulus)
    generators = []
    if modulus % 4 == 0:
        generators.append(lambda n: 1 if n % 4 == 1 else -1)
    if modulus % 8 == 0:
        generators.append(lambda n: 1 if n % 8 in (1, 7) else -1)
    for p in factors:
        if p != 2:
            generators.append(lambda n, p=p: 1 if pow(n, (p-1)//2, p) == 1 else -1)
    for mask in range(1 << len(generators)):
        use = [f for j, f in enumerate(generators) if (mask >> j) & 1]

        def evaluate(n, use=use):
            return prod(f(n) for f in use) if gcd(n, modulus) == 1 else 0

        yield evaluate


def coefficient_sums():
    # Work in Z[X]/Phi_b(X) so that all primitive frequencies modulo b
    # are checked at once. Use exact nonnegative rational magnitudes.
    rows = principal = nonzero = 0
    for b in range(1, 41):
        odd_part = b >> order_two(b)
        for q in (2, 4, 8, 32):
            for r in range(1, q, 2):
                for index, chi in enumerate(real_characters(q*b)):
                    cs = [chi(q*s + r) for s in range(b)]
                    if index == 0:
                        diff = cs[:]
                        if b % 2:
                            diff[(-pow(q, -1, b)*r) % b] -= mobius(b)
                        require(not any(divide_monic(diff, cyclotomic(b))[1]),
                                ("principal", b, q, r))
                        principal += 1
                    autocorrelation = [
                        sum(cs[j]*cs[(j-k) % b] for j in range(b))
                        for k in range(b)]
                    remainder = divide_monic(autocorrelation, cyclotomic(b))[1]
                    require(not any(remainder[1:]) and remainder[0] >= 0,
                            ("rational squared modulus", b, q, r, index))
                    if remainder[0]:
                        require(b % 16 and mobius(odd_part),
                                ("vanishing", b, q, r, index))
                        require(remainder[0] * phi(q)**2 * phi(odd_part)**2
                                <= odd_part * phi(q*b)**2,
                                ("Gauss bound", b, q, r, index))
                        nonzero += 1
                    rows += 1
    return rows, principal, nonzero


def cofactor_triples():
    primes = [n for n in range(3, 320, 2) if prime_factors(n) == (n,)]
    triples = [(x, y, z) for x, y, z in product(primes, repeat=3)
               if 101 <= x+y+z <= 319]
    all_rows = skipped = 0
    for h in range(1, 6):
        q = 1 << h
        prefix = {}
        for p in primes:
            v = p
            word = 0
            for j in range(h):
                word += (v & 1) << j
                v = (3**(v & 1)*v + (v & 1)) // 2
            require(prefix.setdefault(word, p % q) == p % q, ("prefix", p, h))
        omitted = Counter()
        for parts in triples:
            n = sum(parts)
            residues = tuple(p % q for p in parts)
            quotients = tuple(p // q for p in parts)
            m = n // q
            m0 = (n - sum(residues)) // q
            require((n - sum(residues)) % q == 0 and
                    sum(quotients) == m0 and 0 <= m-m0 <= 2,
                    ("coefficient", n, parts, q))
            if min(quotients) == 0:
                omitted[(n, residues)] += 1
                skipped += 1
            all_rows += 1
        for (n, residues), count in omitted.items():
            require(count <= 3 * (n//q + 1), ("omitted", n, residues, count))
    return all_rows, skipped


if __name__ == "__main__":
    print("binary projections, signed lifts", peeling())
    print("Selberg quadratic forms", sieve())
    print("Vaughan log-prime coefficients", vaughan())
    print("character sums, principal, nonzero", coefficient_sums())
    print("triple-prefix rows, cofactor zero", cofactor_triples())
