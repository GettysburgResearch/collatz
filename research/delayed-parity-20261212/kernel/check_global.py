"""Exact character phases, transfer disintegration, and model normalization."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import comb


def require(ok):
    if not ok:
        raise AssertionError("global model control failed")


def words(n):
    # Innermost bit first, equivalent to chronological order.
    for w in product((0, 1), repeat=n):
        grade = offset = 0
        for i, e in enumerate(w):
            offset = 3**e*offset + 2**i*e
            grade += e
        yield w, grade, offset


def evolve(p, d, n):
    q = 0
    for _ in range(n):
        bit = p % 2
        q += bit
        if bit and d > 1:
            d //= 3
            p += d
        elif bit:
            p = 3*p+1
        p //= 2
    return q, p, 2*(p % 2)-1


def phases():
    terms = 0
    for j in range(1, 10):
        mod = 2**(j+1)
        for bits, r, offset in words(j):
            if not bits[0]:
                continue
            inv = pow(3**r, -1, mod)
            for y in (0, 1):
                x = (2**j*y-offset)*inv % mod
                q, out, sign = evolve(x, 1, j)
                require(x % 2 == 1 and q == r and out % 2 == y)
                for c in (-13, -5, 1, 7, 11):
                    # Compare E_j(x)e(-cx/P) to the negative offset
                    # character, as exponents modulo P. No floating point.
                    left = ((sign < 0)*2**j-c*x) % mod
                    right = (2**j+c*inv*offset) % mod
                    require(left == right)
                    # Independently split real and ternary phases.
                    residue = c*offset*pow(mod, -1, 3**r) % 3**r
                    crt = (c*offset-residue*mod)//3**r
                    require(crt % mod == c*inv*offset % mod)
                    terms += 1
    return terms


def split():
    # Replace f by an interval density. Before averaging, GLOBAL (3)
    # holds for any input density with its own grade array. Check the
    # full marked fibres and the odd-source variant of TRANSFER (6).
    cases = labels = 0
    lookup = [list(words(j)) for j in range(8)]
    for n in range(1, 8):
        for d in range(1, 5):
            D = 3**d
            for u in (Fraction(0), Fraction(1, 5), Fraction(-7, 3), Fraction(5, 2)):
                shift = 2**n*u
                lo = shift // 1
                for odd in (False, True):
                    direct = Counter()
                    for p in range(lo+1, lo+D+1):
                        if odd and p % 2 == 0:
                            continue
                        q, _, sign = evolve(p, D, n)
                        direct[p, q, sign] += 1
                        labels += 1
                    disintegrated = Counter()
                    for j in range(n):
                        t = n-j
                        for bits, q, offset in lookup[t]:
                            if q > d or (odd and not bits[0]) or (j and q != d):
                                continue
                            base = shift+3**(d-q)*offset
                            for y in range(base//2**t+1, (base+D)//2**t+1):
                                if j and y % 2 == 0:
                                    continue
                                p = 2**t*y-3**(d-q)*offset
                                extra, _, sign = evolve(y, 3**(d-q), j)
                                disintegrated[p, q+extra, sign] += 1
                    require(disintegrated == direct)
                    cases += 1
    return cases, labels


def probabilities():
    checks = 0
    u = [Fraction(comb(2*t, t), 4**t) for t in range(81)]
    for t, mass in enumerate(u):
        row = [Fraction(comb(t, j)**2, 4**t) for j in range(t+1)]
        require(sum(row) == mass)
        require(sum(j*p for j, p in enumerate(row)) == t*mass/2)
        require(sum((2*j-t)**2*p for j, p in enumerate(row)) ==
                Fraction(t*t, 2*t-1)*mass)
        require(sum(u[j]*u[t-j] for j in range(t+1)) == 1)
        require(sum(u[:t+1]) == (2*t+1)*mass)
        checks += 5
    return checks


if __name__ == "__main__":
    print(dict(phases=phases(), split=split(), probabilities=probabilities()))
