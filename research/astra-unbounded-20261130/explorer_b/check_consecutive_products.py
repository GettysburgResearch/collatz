"""Exact arithmetic checks for quadratic terminal-fibre bookkeeping."""
from fractions import Fraction
from itertools import product
from math import ceil, isqrt, log


def require(test, name):
    if not test:
        raise RuntimeError(name)


def run(start, dates):
    state, grade = start, 0
    for _ in range(dates):
        bit = state % 2
        grade += bit
        state = (3 * state + 1) // 2 if bit else state // 2
    return state, grade


def primes_through(limit):
    sieve = bytearray([1]) * (limit + 1)
    sieve[:2] = b'\x00\x00'
    for p in range(2, isqrt(limit) + 1):
        if sieve[p]:
            sieve[p*p::p] = bytes((limit-p*p)//p + 1)
    return [p for p, prime in enumerate(sieve) if prime]


def simultaneous(rows, cutoff):
    """Rows (initial state, initial raw credit, initial odd credit)."""
    for date in range(max(raw for _, raw, _ in rows), cutoff + 1):
        labels = set()
        for x, raw, odd in rows:
            state, grade = run(x, date - raw)
            labels.add((state, grade + odd))
        if len(labels) == 1:
            return date, labels.pop()
    raise RuntimeError('finite witness failed to meet')


def strip_rows(factors, prefix):
    sources = []
    for p in factors:
        for i in range(prefix + 1):
            state, grade = run(p, i)
            sources.append((state, i, grade))
    return [(x*y, i+j, g+h) for x, i, g in sources for y, j, h in sources]


def nested_rows():
    # The candidate lower-count proof uses large fibres. Here the affine family,
    # the previous physical factor prefix, and every accumulated grade are exact.
    starts = {}
    for prime in primes_through(1200):
        for i in range(1, 9):
            state, grade = run(prime, i)
            starts.setdefault(state, []).append((prime, i, grade))
    pulled_back = fused_bases = 0
    for w in range(3, 801):
        states = [(3**e*w+d, e, d) for e in range(2) for d in range(2)]
        values = [(value, e) for value, e, _ in states]
        for b in range(1, 101):
            values = [(run(x,1)[0], g + x%2) for x,g in values]
            if len(set(values)) != 1:
                continue
            u, g = values[0]
            fused_bases += 1
            for value,e,_ in states:
                for prime,i,grade in starts.get(value, []):
                    if grade < e:
                        continue
                    k = grade-e
                    require(run(prime, i+b) == (u, k+g), 'nested true factor grade')
                    h, t = 3, 17
                    require(Fraction(3**h, 2**t) * Fraction(3**(k+g), 2**(i+b))**2 ==
                            Fraction(3**(h+2*(k+g)), 2**(t+2*(i+b))),
                            'nested square terminal coefficient')
                    pulled_back += 1
            break
    require(fused_bases > 0 and pulled_back > 0, 'nonempty exact transport checks')
    return fused_bases, pulled_back


def main():
    primes = primes_through(50000)
    gap_checks = 0
    for lower in range(5000, 43000, 997):
        width = 1 + lower // 12
        points = [p for p in primes if lower < p <= lower + width]
        cutoff = ceil(8*log(lower))
        small = sum(q-p <= cutoff for p, q in zip(points, points[1:]))
        require(small >= len(points)-1-width//cutoff, 'local gap lower count')
        gap_checks += 1
    for height in [4, 15, 64, 257, 1024]:
        weights = [Fraction(1) for _ in range(height+1)]
        for p in primes:
            if p > height:
                break
            if p == 2:
                continue
            for d in range(p, height+1, p):
                weights[d] *= Fraction(p-1, p-2)
        euler = Fraction(1)
        for p in primes:
            if p > height:
                break
            if p > 2:
                euler *= 1 + Fraction(1, p*(p-2))
        require(sum(weights[1:]) <= height*euler, 'singular-factor mean')
    count = 0
    for n, a, b, i, j in product(range(3, 120), [0, 2, 12], [0, 6], range(5), range(5)):
        x, g = run(n+a, i)
        y, h = run(n+b, j)
        c = 2**i*x - 3**g*(n+a)
        d = 2**j*y - 3**h*(n+b)
        require(c >= 0 and d >= 0, 'positive native prefix intercept')
        require(2**(i+j)*x*y == 3**(g+h)*(n+a)*(n+b) +
                3**g*(n+a)*d + 3**h*(n+b)*c + c*d, 'quadratic prefix numerator')
        count += 1
    a, b = 15017, 15031
    pos = primes.index(a)
    require(primes[pos+1] == b, 'consecutive prime witness')
    print('ordinary quadratic prefix identities:', count)
    print('local gap-count windows:', gap_checks)
    print('nested fused bases and genuine prime-prefix transports:', nested_rows())
    print('consecutive factors:', (a, b), 'their counted merger:',
          simultaneous([(a, 0, 0), (b, 0, 0)], 250))
    print('all three original products, counted merger:', simultaneous(strip_rows([a,b],0), 600))
    for prime in [19, 139, 233]:
        print('prime', prime, 'one-step quadratic rows, adjusted counted merger:',
              simultaneous(strip_rows([prime], 1), 600))


if __name__ == '__main__':
    main()
