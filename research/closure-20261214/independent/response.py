"""Exact finite identities for RESPONSE and TRACE. No asymptotic claims."""
from fractions import Fraction
from functools import lru_cache
from itertools import product
from math import comb, factorial

ORDER = 4


def shortcut(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


@lru_cache(None)
def derivatives(n, q):
    """Derivatives at zero of (1+z)^q (1-z)^(n-q)."""
    values = []
    for k in range(ORDER + 1):
        values.append(factorial(k) * sum(
            (-1)**(k-r) * comb(q, r) * comb(n-q, k-r)
            for r in range(k + 1)))
    b = 2 * q - n
    assert values[1] == b
    assert values[4] == b**4 - (6*n - 8)*b*b + 3*n*(n - 2)
    return tuple(values)


def inverse_words(y, n):
    if not n:
        yield y, ()
        return
    for x, word in inverse_words(2 * y, n - 1):
        yield x, word + (0,)
    if y % 3 == 2:
        for x, word in inverse_words((2 * y - 1) // 3, n - 1):
            yield x, word + (1,)


def cut(word):
    scores = [0]
    for bit in word:
        scores.append(scores[-1] + 11 - 20 * bit)
    return scores.index(max(scores))


def legal_modulo(y, word):
    a = 0
    for j, bit in enumerate(word):
        a = 3**bit * a + (bit << j)
    return (y * 2**len(word) - a) % 3**sum(word) == 0


def add_derivatives(row, d, mass):
    for k, c in enumerate(d):
        row[k] += c * mass


def product_rule(d, e):
    return tuple(sum(comb(k, i) * d[i] * e[k-i] for i in range(k + 1))
                 for k in range(ORDER + 1))


@lru_cache(None)
def strict(u, h):
    r = [Fraction(0)] * (ORDER + 1)
    p = r.copy()
    for x, word in inverse_words(u, h):
        if cut(word) == h:
            q = sum(word)
            add_derivatives(r, derivatives(h, q), Fraction(3**q, 2**h))
            add_derivatives(p, derivatives(h, q), Fraction(u, x))
    return r, p


def check(y, n):
    direct_r = [Fraction(0)] * (ORDER + 1)
    direct_p = direct_r.copy()
    measured = set()
    for x, word in inverse_words(y, n):
        assert word not in measured and legal_modulo(y, word)
        measured.add(word)
        z = x
        for b in word:
            assert z % 2 == b
            z = shortcut(z)
        assert z == y
        h = cut(word)
        assert cut(word[:h]) == h and cut(word[h:]) == 0
        q = sum(word)
        add_derivatives(direct_r, derivatives(n, q), Fraction(3**q, 2**n))
        add_derivatives(direct_p, derivatives(n, q), Fraction(1, x))
    if n <= 10:
        assert measured == {w for w in product((0, 1), repeat=n)
                            if legal_modulo(y, w)}
    split_r = [Fraction(0)] * (ORDER + 1)
    split_p = split_r.copy()
    for j in range(n + 1):
        for u, word in inverse_words(y, j):
            if cut(word) != 0:
                continue
            q = sum(word)
            assert 20 * q >= 11 * j
            a, c = strict(u, n-j)
            d = derivatives(j, q)
            add_derivatives(split_r, product_rule(a, d), Fraction(3**q, 2**j))
            add_derivatives(split_p, product_rule(c, d), Fraction(1, u))
    assert split_r == direct_r and split_p == direct_p
    return len(measured)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    total = sum(check(y, n) for y in range(1, 41) for n in range(17))
    print("Exact word and derivative checks:", total, "paths through depth 16")
