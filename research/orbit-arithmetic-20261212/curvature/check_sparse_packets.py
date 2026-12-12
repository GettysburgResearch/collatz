"""Check the sparse ternary obstruction and nonconsecutive interpolation."""
from itertools import product
from math import comb
from fractions import Fraction
from random import Random

OFFSETS = (0, 1, 3, 4, 6, 7, 9, 12, 18, 21, 27, 36, 54, 63)
SHORT = (0, 1, 3, 4, 6, 7)


def evaluate(coefficients, j):
    return sum(c * comb(j, k) for k, c in enumerate(coefficients))


def difference_coeffs(row):
    values = []
    while row:
        values.append(row[0])
        row = [b-a for a, b in zip(row, row[1:])]
    return values


def v3(x):
    assert x
    count = 0
    while x % 3 == 0:
        x //= 3
        count += 1
    return count


def main():
    rng = Random(385)
    assert len(set(OFFSETS)) == 14
    for h, j in product(range(3), SHORT):
        assert 3**h * j in OFFSETS
    allowed = {(a-b) % 9 for a, b in product([0, 2, 5], repeat=2)}
    assert allowed == {0, 2, 3, 4, 5, 6, 7}
    tests = 0
    for q in (3, 9, 27, 81):
        for _ in range(100):
            c = [rng.randrange(-50, 51) * 3**rng.randrange(6) for i in range(q)]
            if all(x == 0 for x in c[1:]):
                c[1] = 1
            differences = [evaluate(c, i+q) - evaluate(c, i) for i in range(q)]
            k, i = min((v3(x), i) for i, x in enumerate(differences) if x)
            origin = evaluate(c, i)
            for h in (0, 1, 2):
                power = 3**(k+h)
                y = [evaluate(c, i+q*(3**h)*v) - origin for v in SHORT]
                assert all(x % power == 0 for x in y)
                for scale in (1, 2, 4, 5, 7, 8):
                    for shift in range(9):
                        assert not {(shift + scale*(x//power)) % 9 for x in y} <= allowed
                tests += 1
    print(tests, "stride cases and", tests*54, "affine masks passed")
    for q in (3, 9, 27):
        base = 2**(20*q)
        ratio = Fraction(2**20+1, 2**20)
        first = [round(base * ratio**i) for i in range(q)]
        z = difference_coeffs(first)
        for w, i in product(OFFSETS, range(q)):
            j = q*w+i
            value = round(base * ratio**j)
            assert abs(evaluate(z, j) - value) <= 2**(66*q)
            assert evaluate([v % 1024 for v in z], j) % 1024 == evaluate(z, j) % 1024
    print("Nonconsecutive interpolation passed")


if __name__ == "__main__":
    main()
