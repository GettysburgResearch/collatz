"""Exact source selectors for the early-coupling obstruction.

This checks arithmetic on every tested cylinder. It does not numerically
estimate a probability tail or replace its written martingale proof.
"""

from collections import Counter
import json


def require(statement):
    if not statement:
        raise ArithmeticError("selected survival interface failed")


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def main():
    counts = Counter()
    for h in range(4, 21):
        for m in range(1, min(7, (h - 1) // 2) + 1):
            modulus = 1 << m
            for c0 in (-173, 0, 91):
                for r in range(modulus):
                    x = r + 29 * modulus
                    upper = 3 ** (h + 1) * x
                    even_c = c0 + (-upper - c0) % modulus
                    odd_c = c0 + (-1 - upper - c0) % modulus
                    require(c0 <= even_c < c0 + modulus)
                    require(c0 <= odd_c < c0 + modulus)
                    require(even_c != odd_c)
                    low, even, odd = x, upper + even_c, upper + odd_c
                    low_grade = 0
                    for j in range(m + 1):
                        require(h - low_grade >= h - m)
                        require(h + j - low_grade >= h - m)
                        require(odd - 3**j * even ==
                                (3**j * (odd_c - even_c + 1) - (1 << j)) // (1 << j))
                        counts["exact_pair_offsets"] += 1
                        if j < m:
                            require(even % 2 == 0)
                            require(odd % 2 == 1)
                            low_grade += low % 2
                            low, even, odd = step(low), step(even), step(odd)
                            counts["opposite_parity_dates"] += 1
                    counts["complete_source_cylinders"] += 1
    print(json.dumps(dict(sorted(counts.items())), indent=2))


if __name__ == "__main__":
    main()
