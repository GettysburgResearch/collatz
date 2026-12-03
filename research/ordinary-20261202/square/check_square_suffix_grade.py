"""Check the exact branch, grade and slope identities on finite ordinary squares."""

from collections import Counter
from math import comb


def iterate(x, steps):
    grade = 0
    for _ in range(steps):
        if x % 2:
            x = 3 * x + 1
            grade += 1
        x //= 2
    return x, grade


def main():
    cases = 0
    for k in range(3, 10):
        h = k - 1
        modulus = 2**h
        bins = Counter(iterate(x, h)[1] for x in range(modulus))
        for grade in range(h + 1):
            if bins[grade] != comb(h, grade):
                raise AssertionError((k, grade, bins))
        for a in range(1, 2**k, 2):
            initial, early_grade = iterate(a * a, k + 1)
            slope = a * 3**early_grade
            for b in range(12, 31):
                root = a + 2**k * b
                state, grade = iterate(root * root, k + 1)
                predicted = initial + 3**early_grade * (a * b + 2 ** (k - 1) * b * b)
                if (state, grade) != (predicted, early_grade):
                    raise AssertionError((a, b, k, "early branch"))
                if state % modulus != (initial + slope * b) % modulus:
                    raise AssertionError((a, b, k, "late progression"))
                if iterate(state, h)[1] != iterate(root * root, 2 * k)[1] - early_grade:
                    raise AssertionError((a, b, k, "total grade"))
                cases += 1
    print(f"Verified {cases} ordinary root lifts and all suffix grade counts at seven depths")


if __name__ == "__main__":
    main()
