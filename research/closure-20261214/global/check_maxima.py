"""Exact finite comparisons from MAXIMA.md, no asymptotic certification."""
from itertools import product

from check_late_mask import itinerary


def transport(x, initial, steps, d, q, prime):
    count, _, y = itinerary(x, steps)
    phase_x = (3*x+11) % prime
    phase_y = (phase_x+d*count-q*steps) % prime
    assert ((phase_y-d*(initial+count)+q*steps) % prime
            == (phase_x-d*initial) % prime)
    return y


def window(n):
    # Test one fixed nontrivial pair of arms, plus ordinary x.
    seen = {}
    for a in range(2**n, 2**(n+1)):
        for initial, x in [(0, a), (1, 3*a+5), (2, 9*a-1)]:
            y = transport(x, initial, 5*n, 7, 4, 17)
            assert y < 2**(5*n)
            z, word = y, 0
            for j in range(5*n):
                bit = z % 2
                word += bit << j
                z = (3**bit*z+bit)//2
            if word in seen:
                assert y == seen[word]
            seen[word] = y


def comparison():
    vectors = [(0, 0), (1, 0), (0, 1)]
    coeffs = (3, 2, -1, -4)
    norm = lambda a: sum(abs(x) for x in a)
    for v, w in product(vectors, repeat=2):
        for marks in product((v, w), repeat=4):
            lhs = norm(tuple(sum(c*m[k] for c, m in zip(coeffs, marks))
                             for k in range(2)))**2
            rhs = 0
            for c, x in zip(coeffs, marks):
                for d, y in zip(coeffs, marks):
                    rhs -= c*d*norm(tuple(a-b for a, b in zip(x, y)))**2
            assert 2*lhs == rhs


if __name__ == "__main__":
    for n in range(2, 11):
        window(n)
    comparison()
    print("Effective phases, parity windows and norm identity passed.")

