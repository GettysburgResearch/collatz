"""Exact rational constants for the fourth-difference spectral and row norm."""

from collections import Counter
from fractions import Fraction


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def check():
    coefficients = {0: 1}
    for stride in (1, 2, 3, 5):
        result = Counter()
        for degree, weight in coefficients.items():
            result[degree + stride] += weight
            result[degree] -= weight
        coefficients = {d: w for d, w in result.items() if w}
    require(sum(w*w for w in coefficients.values()) == 8, "constant Fourier coefficient")
    cosine = Counter()
    for d, w in coefficients.items():
        for e, v in coefficients.items():
            if d > e:
                cosine[d-e] += 2*w*v
    require([cosine[j] for j in range(1, 12)] ==
            [0, -8, -2, 4, -4, -4, 6, 4, -2, -4, 2], "cosine coefficients")
    sizes = {2: 8192, 3: 4096, 5: 2048, 7: 2048, 11: 1024}
    weights = Counter()
    for j, v in cosine.items():
        k = j
        for prime in sizes:
            while k % prime == 0:
                weights[prime] += abs(v)
                k //= prime
        require(k == 1, "factorization support")
    require(list(weights[p] for p in sizes) == [36, 10, 8, 6, 2], "translation weights")
    bound = 8 + Fraction(8, 8191) + sum(Fraction(2*weights[p], sizes[p]) for p in sizes)
    require(bound < Fraction(8033, 1000), "spectral norm")
    require(bound*(1+Fraction(1, 8192))/4 < Fraction(2009, 1000), "finite row variance")
    log_milli = {2: 1000, 3: 1585, 5: 2322, 7: 2808, 11: 3460}
    require(all(p**1000 <= 2**v for p, v in log_milli.items()), "directed prime logs")
    box_log = sum((sizes[p]-1)*Fraction(log_milli[p], 1000) for p in sizes)
    require(16+box_log < 28800 and 16+box_log/2 < 14400, "support and mean-log cost")
    print("squared spectral norm below", float(bound), "mean log stride below", float(16+box_log/2))


if __name__ == "__main__":
    check()
