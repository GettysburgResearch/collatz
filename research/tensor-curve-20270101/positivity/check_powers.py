"""Finite checks of SparseEGF §2 and the coefficient minors in LargePowers."""
from fractions import Fraction
from itertools import combinations_with_replacement, product


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def period_residues():
    tested = 0
    for a in range(1, 9):
        for word in product((0, 1), repeat=a):
            offset = 0
            for j, bit in enumerate(word):
                offset = (1+2*bit)*offset + bit*2**j
            z = Fraction(offset, 2**a-3**sum(word))
            c, d = z.numerator, z.denominator
            assert d % 2
            y = z
            for bit in word:
                assert y.denominator % 2 and y.numerator % 2 == bit
                y = ((1+2*bit)*y+bit)/2
            assert y == z
            for length in range(a, 4*a+1):
                x = (c*pow(d, -1, 2**length)) % (2**length) + 2**length
                state = x
                for j in range(length):
                    assert state % 2 == word[j % a]
                    state = step(state)
                assert d*x-c and (d*x-c) % (2**length) == 0
                assert 2**length <= d*x+abs(c)
                tested += 1
    return tested


def rank_mod(columns, prime):
    basis = {}
    for col in columns:
        v = list(col)
        for i, a in enumerate(v):
            if not a:
                continue
            if i not in basis:
                inv = pow(a, -1, prime)
                basis[i] = [(b*inv) % prime for b in v]
                break
            row = basis[i]
            for j in range(i, len(v)):
                v[j] = (v[j]-a*row[j]) % prime
    return len(basis)


def test_minor(k, length=112):
    # Four series with a=±k, r=0,1. Include derivatives through order 1,
    # total jet degree at most 2, and t degree at most 1.
    prime = 2_147_483_647
    assert all(prime % d for d in range(2, 46_342))
    states = [837_799]
    for _ in range(length):
        states.append(step(states[-1]))
    assert all(x % prime for x in states)
    factorial = [1]
    for n in range(1, length+1):
        factorial.append(factorial[-1]*n % prime)
    jets = [[1] + [0]*(length-1)]
    for a, r in product((k, -k), (0, 1)):
        coeff = [pow(x, a, prime)*pow(f, -r, prime) % prime
                 for x, f in zip(states, factorial)]
        jets.append(coeff[:length])
        jets.append([(n+1)*c % prime for n, c in enumerate(coeff[1:])])
    columns = []
    for f, g in combinations_with_replacement(jets, 2):
        fg = [sum(f[j]*g[n-j] for j in range(n+1)) % prime for n in range(length)]
        columns.extend((fg, [0]+fg[:-1]))
    rank = rank_mod(columns, prime)
    assert rank == len(columns) == 90
    return rank


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions.')
    print('periodic rational residue tests', period_residues())
    print('joint finite ranks', [test_minor(k) for k in (1, 12, 100, 10**6)])
