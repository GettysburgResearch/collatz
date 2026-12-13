"""Verify the finite blocked cuts and signed source identity in NEAR §§4–5."""

from collections import Counter, defaultdict
from itertools import product


def require(condition):
    if not condition:
        raise ArithmeticError("blocked source mismatch")


def digit(word):
    """2^t y = 3^h x + d in chronological order."""
    value = 0
    for index, bit in enumerate(word):
        value = 3**bit * value + (bit << index)
    return value


def signed_row(t, h, values, modulus, source):
    """Strip the common factor 3^h p^h (1-p)^(t-h)."""
    q = 3**h
    period = q * modulus
    inverse = pow(2, -t, period)
    out = Counter()
    for value in values:
        base = inverse * value % q
        shifted = inverse * (value + q * source) % period
        out[shifted] += modulus
        for address in range(base, period, q):
            out[address] -= 1
    return {x: a for x, a in out.items() if a}


def check(block, blocks, numerator, denominator):
    strict = defaultdict(list)
    roots = defaultdict(list)
    direct = defaultdict(list)
    n = block * blocks
    for t in range(0, n + 1, block):
        for word in product((0, 1), repeat=t):
            key = (t, sum(word))
            value = digit(word)
            scores = [numerator * i - denominator * sum(word[:i])
                      for i in range(0, t + 1, block)]
            if all(a < scores[-1] for a in scores[:-1]):
                strict[key].append(value)
            if max(scores) == 0:
                roots[key].append(value)
            if t == n:
                direct[key].append(value)
        for values in roots.values():
            require(len(values) == len(set(values)))
    count = 0
    for modulus in (1, 3, 5, 9, 15):
        for source in {0, 1 % modulus, modulus - 1}:
            rows = {key: signed_row(*key, values, modulus, source)
                    for key, values in strict.items()}
            for (_, k), values in direct.items():
                got = Counter()
                generated = []
                period = 3**k * modulus
                for (t, h), digits in roots.items():
                    key = (n - t, k - h)
                    if key not in strict:
                        continue
                    scale = 3**h
                    inverse = pow(2, -t, period)
                    for d in digits:
                        generated.extend(scale * a + (d << (n - t))
                                         for a in strict[key])
                        for y, coeff in rows[key].items():
                            got[inverse * (scale * y + d) % period] += coeff
                require(sorted(generated) == sorted(values))
                expected = signed_row(n, k, values, modulus, source)
                require({x: a for x, a in got.items() if a} == expected)
                count += 1
    return count


if __name__ == "__main__":
    print("Blocked rows verified:",
          sum(check(*case) for case in [(2, 5, 3, 5), (3, 3, 5, 9), (4, 2, 5, 8)]))
