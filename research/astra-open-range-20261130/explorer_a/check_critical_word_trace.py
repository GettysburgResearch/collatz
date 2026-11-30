"""Verify finite word identities by independent binary and ternary constructions."""

from fractions import Fraction
from itertools import product
from math import isclose, log


def require(condition, description):
    if not condition:
        raise ValueError(description)


def native(x):
    return x // 2 if x % 2 == 0 else (3 * x + 1) // 2


def positive_representative(numerator, denominator, modulus):
    residue = numerator * pow(denominator, -1, modulus) % modulus
    return residue if residue else modulus


def verify_depth(time):
    binary_modulus = 2**time
    seen = set()
    word_trace = 0.0
    source_trace = 0.0
    for word in product((0, 1), repeat=time):
        grade = 0
        coefficient = 0
        for pos, bit in enumerate(word):
            if bit:
                coefficient = 3 * coefficient + 2**pos
                grade += 1
        ternary_modulus = 3**grade
        u = positive_representative(-coefficient, ternary_modulus, binary_modulus)
        v = positive_representative(coefficient, binary_modulus, ternary_modulus)
        require(u not in seen, f"duplicate positive source {u}")
        seen.add(u)
        pos, neg = u, u - binary_modulus
        loss = Fraction(1)
        for bit in word:
            require(pos % 2 == neg % 2 == bit, f"parity mismatch {(word, u)}")
            if bit:
                loss *= Fraction(3 * pos, 3 * pos + 1)
            pos, neg = native(pos), native(neg)
        x = Fraction(u, binary_modulus)
        y = Fraction(v, ternary_modulus)
        offset = Fraction(coefficient, ternary_modulus)
        require(pos == v and neg == v - ternary_modulus, f"output mismatch for {word}")
        require(x <= y <= 1 and y - x == offset / binary_modulus, f"no-wrap order {word}")
        require(x / y == loss, f"gain mismatch for {word}")
        word_trace += log(y / x) / x / binary_modulus
    for u in range(1, binary_modulus + 1):
        n = u
        for _ in range(time):
            if n % 2:
                source_trace += log(1 + Fraction(1, 3 * n)) / u
            n = native(n)
    require(len(seen) == binary_modulus, "incomplete source permutation")
    require(isclose(word_trace, source_trace, rel_tol=1e-12, abs_tol=1e-12), "quadratic trace")
    return len(seen)


if __name__ == "__main__":
    words = sum(verify_depth(t) for t in range(13))
    print(f"checked {words} words through depth 12, including both endpoint lifts and loss products")
