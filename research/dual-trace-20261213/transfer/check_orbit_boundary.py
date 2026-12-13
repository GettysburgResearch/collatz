"""Exact finite controls for BOUNDARY.md. Uses only the Python standard library."""

from fractions import Fraction
from itertools import combinations, product
from math import comb, gcd

from check_extension import check, divisors, mobius, ramanujan, tensor_trace


def totient(m):
    return sum(mobius(m // d) * d for d in divisors(m))


def compare(n, q, s):
    a, b = 3**q, 2**n
    digits = [
        sum(2**i * 3 ** (q - j - 1) for j, i in enumerate(word))
        for word in combinations(range(n), q)
    ]
    check(a < b and len({c % (b // 2) for c in digits}) == comb(n, q), "alphabet")
    D = b**s - a**s
    offsets = [
        sum(a ** (s - j - 1) * b**j * c for j, c in enumerate(letters))
        for letters in product(digits, repeat=s)
    ]
    # Direct orbit multiplicities on roots of each exact order m.
    weighted = primitive = 0
    for m in divisors(D):
        length = min(d for d in divisors(s) if (b**d - a**d) % m == 0)
        value = sum(ramanujan(m, gcd(offset, m)) for offset in offsets)
        weighted += s // length * value
        if length == s:
            primitive += value
    # Independent tensor matrices.
    terms = {}
    for k in divisors(s):
        d = s // k
        terms[k] = (b**d - a**d) * tensor_trace(a, b, digits, k, d, False)
    check(weighted == sum(totient(k) * terms[k] for k in terms), "Y", n, q, s)
    check(primitive == sum(mobius(k) * terms[k] for k in terms), "L", n, q, s)
    check(abs(primitive - terms[1]) <= weighted - terms[1], "sign")
    return len(offsets)


def check_perron(k):
    # For C in {1,2} every cycle lies in [k,2k] by taking its minimum
    # and maximum. Restriction to this invariant interval preserves
    # all nonzero eigenvalues by triangularization of transient states.
    matrix = [
        [(y - k, comb(k, t)) for y in range(k, 2*k + 1)
         if 0 <= (t := 4*y - 3*x - k) <= k]
        for x in range(k, 2*k + 1)
    ]
    vector = [1] * (k + 1)
    for _ in range(3*k):
        previous = vector
        vector = [sum(t * previous[y] for y, t in row) for row in matrix]
    # The componentwise bounds apply to A_k, not U_k.
    check(min(previous) > 0, "positive witness")
    ratios = [Fraction(4*v, 2**k * u) for u, v in zip(previous, vector)]
    lo, hi = min(ratios) - 1, max(ratios) - 1
    check(2 * Fraction(676, 1000)**k < lo <= hi < 2 * Fraction(677, 1000)**k,
          "spectral enclosure", k)
    return lo, hi


def main():
    cases = words = 0
    for n, q, last in ((2, 1, 12), (3, 1, 8), (4, 2, 6), (5, 3, 4), (6, 3, 3)):
        for s in range(1, last + 1):
            words += compare(n, q, s)
            cases += 1
    print(f"PASS {cases} pairs of orbit traces, {words} blocked words")
    for k in (23, 29, 31, 32, 37, 41, 53, 64, 71, 97):
        check_perron(k)
        print(f"PASS 2(676/1000)^{k} < lambda_{k} - 1 < 2(677/1000)^{k}")


if __name__ == "__main__":
    main()
