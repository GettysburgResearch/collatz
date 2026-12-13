"""Exact checks for moving disjointness and the ternary fibre labels."""
from fractions import Fraction
from itertools import product


def require(condition):
    if not condition:
        raise AssertionError("moving grid control failed")


def odd_next(p, d, h):
    n = 0
    while h or p % 2 == 0:
        if p == 0 or n > 60:
            raise AssertionError("unexpected parity word")
        if p % 2:
            d //= 3
            p += d
            h -= 1
        p //= 2
        n += 1
    return p, n


def inverse_labels():
    cases = 0
    for d in (1, 3, 9):
        seen = set()
        for s in range(9):
            for bits in product(range(2), repeat=s):
                h = offset = 0
                for j, bit in enumerate(bits):
                    offset += bit*2**(s-j-1)*3**h
                    h += bit
                for x in range(-11, 12, 2):
                    p = 2**s*x-d*offset
                    require((h, p) not in seen)
                    seen.add((h, p))
                    require(odd_next(p, d*3**h, h) == (x, s))
                    cases += 1
    return cases


def shifted():
    cases = samples = 0
    for n in range(1, 10):
        period = 2**(n+1)
        for d in (3, 9, 27, 81, 243):
            inv = pow(d, -1, period)
            for a in (Fraction(0), Fraction(1, 7), Fraction(-5, 16),
                      Fraction(4, 3), Fraction(-3)):
                start = 2**n*a
                # The centering in the full positive-shifted sample.
                mesh = set()
                for i in range(d):
                    x = 1 + int((start+period*i)//d)
                    p = d*x-period*i
                    require(start < p <= start+d)
                    require(p*inv % period == x % period)
                    mesh.add(p)
                    samples += 1
                require(len(mesh) == d)
                # The odd-label substitution in L^d G_n.
                for p in range(-3*d, 3*d+1, 2):
                    i = -p*pow(period, -1, d) % d
                    x = (p+period*i)//d
                    require(x % 2 == 1 and d*x-period*i == p)
                    require(x % period == p*inv % period)
                    require(x-(start+period*i)/d == (p-start)/d)
                    samples += 1
                cases += 1
    return cases, samples


if __name__ == "__main__":
    print(dict(inverse_labels=inverse_labels(), shifted=shifted()))
