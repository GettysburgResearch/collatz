"""Finite checks of TRIT.md. Run with python3 -B check_trit.py."""
from fractions import Fraction
from math import comb

from check_current import require, step


def trit(word, n):
    k = word.bit_count()
    modulus = 3 ** k
    r = 0
    inv = pow(2, -1, modulus)
    for i in range(n):
        digit = word >> i & 1
        r = (r * 3 ** digit + digit) * inv % modulus
    return r or modulus


def check_inputs(n):
    grades = [set() for _ in range(n + 1)]
    for x in range(1, (1 << n) + 1):
        word = 0
        state = x
        product = Fraction(1)
        for i in range(n):
            if state & 1:
                word += 1 << i
                product *= Fraction(3 * state, 3 * state + 1)
            state = step(state)
        r = trit(word, n)
        k = word.bit_count()
        require(state == r)
        require(product / x == Fraction(3 ** k, (1 << n) * r))
        require(word not in grades[k])
        grades[k].add(word)
        shifted = x + (1 << n)
        for _ in range(n):
            shifted = step(shifted)
        require(shifted == r + 3 ** k)
    for k in range(n + 1):
        require(len(grades[k]) == comb(n, k))
    return 1 << n


def tail(t, i):
    return Fraction(sum(comb(t, j) for j in range(max(0, i), t + 1)), 1 << t)


def check_losses(x, n):
    for k in range(n + 1):
        state, q = x, 0
        product = Fraction(1)
        losses = 0
        terms = 0
        for i in range(n):
            sign = 2 * (state & 1) - 1
            j = k - 1 - q
            if 0 <= j <= n - 1 - i:
                terms += sign * product * Fraction(comb(n - 1 - i, j),
                                                    1 << (n - 1 - i))
            if sign > 0:
                new_product = product * Fraction(3 * state, 3 * state + 1)
                q += 1
                losses += (product - new_product) * tail(n - 1 - i, k - q)
                product = new_product
            state = step(state)
        require(terms == 2 * (product * (q >= k) - tail(n, k) + losses))
    return n + 1


if __name__ == '__main__':
    print("Trit words and ordered inputs:",
          sum(check_inputs(n) for n in range(14)))
    print("Survival loss identities:",
          sum(check_losses(x, n)
              for n in [0, 1, 2, 7, 16, 30] for x in range(1, 65)))
