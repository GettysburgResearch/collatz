"""Strict words, ternary shifts and rational companions at finite levels.

Exact finite arithmetic only. No asymptotic total variation claim is
inferred from the output.
"""
from __future__ import annotations

from fractions import Fraction
from itertools import product

from check_observations import T, paths, require
from check_matched import affine, strict


def run(x: Fraction, n: int) -> tuple[Fraction, tuple[int, ...]]:
    departure = []
    for _ in range(n):
        require(x.denominator % 2 == 1)
        b = x.numerator % 2
        x = ((3*x+1) if b else x)/2
        departure.append(b)
    return x, tuple(reversed(departure))


def matching() -> None:
    cases = contacts = rational = 0
    for n in range(4, 11):
        table = {}
        for w in product((0, 1), repeat=n):
            if strict(w):
                require(affine(w) not in table)
                table[affine(w)] = w
        for y in (2, 5, 7, 11, 41):
            for record in paths(y, n, True):
                x, k, b = record.x[-1], record.q[-1], record.beta[-1]
                a = Fraction(3**k, 2**n)
                for q in range(1, n+1):
                    for p in (-2, 1, 3, 5):
                        h = Fraction(p*3**q, 2**n)
                        xp = x + p*Fraction(3)**(q-k)
                        end, word = run(xp, n)
                        candidate = table.get((a, b-h))
                        match = end == y and sum(word) == k and strict(word)
                        require(match == (candidate is not None))
                        if match:
                            require(candidate == word)
                            require(y-h == affine(word)[0]*x+affine(word)[1])
                            contacts += 1
                            rational += xp.denominator != 1
                        cases += 1
    require(rational > 0)
    print(f"{cases} pair tests, {contacts} matches, "
          f"{rational} matches using a nonintegral companion")


def test_tapes() -> None:
    pairs = set()
    for b in range(2, 7):
        for d in (-5, -2, 0, 1, 4):
            pairs.clear()
            for x, p in product(range(2**b), repeat=2):
                a, w = run(Fraction(x), b)
                z = x
                for _ in range(b):
                    z = T(z)
                require(a == z)
                _, v = run(x + p*Fraction(3)**d, b)
                pairs.add((w, v))
            require(len(pairs) == 4**b)
    print("Complete independent binary tapes through six bits")


if __name__ == "__main__":
    test_tapes()
    matching()
