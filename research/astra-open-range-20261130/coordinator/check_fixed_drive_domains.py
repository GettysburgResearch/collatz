"""Finite independent controls of the fixed-drive domain formula.

The carry implementation is compared with a separate exact-value digit
extraction algorithm. This is bounded arithmetic evidence, not an infinite
language theorem or a Collatz convergence check.
"""

from fractions import Fraction
from itertools import product
import hashlib
import json


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def value(word):
    result = Fraction(0)
    for digit in reversed(word):
        result = (3 * result + digit) / 2
    return result


def expansion(x):
    """Greedy low-digit extraction on a nonnegative dyadic rational."""
    if x < 0:
        return None
    out = []
    while x:
        a, b = x.numerator, x.denominator
        require(b & (b - 1) == 0, "nondyadic input")
        digit = (2 * a * pow(b, -1, 3)) % 3
        out.append(digit)
        x = (2 * x - digit) / 3
        if x < 0:
            return None
    return tuple(out)


def scan(word):
    carry = 0
    out = []
    for digit in word:
        output = (2 * (digit - 2 * carry)) % 3
        next_carry = (2 * output - digit + 2 * carry) // 3
        require(0 <= next_carry <= 2, "carry range")
        require(2 * output - digit + 2 * carry == 3 * next_carry,
                "local balance")
        out.append(output)
        carry = next_carry
    return tuple(out), carry


def apply_word(script, digits):
    state = digits
    for letter in script:
        if letter == "J":
            state = (1,) + state
        else:
            state, carry = scan(state)
            if carry:
                return None
    return state


def intrinsic(script):
    low = ()
    anchor = halves = joins = 0
    for letter in script:
        if letter == "J":
            low = (1,) + low
            joins += 1
        else:
            low, carry = scan(low)
            anchor += 2**halves * carry
            halves += 1
    return anchor, halves, joins, low


def main():
    inputs = [(digits, value(digits))
              for digits in product(range(3), repeat=5)]
    scripts = [w for length in range(9)
               for w in product("JH", repeat=length)]
    counts = {"scripts": len(scripts), "represented_inputs": len(inputs),
              "domain_comparisons": 0, "accepted_outputs": 0,
              "constructed_domain_points": 0, "erasure_controls": 0}
    digest = hashlib.sha256()
    for script in scripts:
        m, h, j, low = intrinsic(script)
        require(0 <= m < 2**(h + 1), "anchor bound")
        require(len(low) == j, "prefix length")
        for digits, x in inputs:
            remainder = (x - m) / 2**h
            extracted = expansion(remainder)
            actual = apply_word(script, digits)
            require((actual is not None) == (extracted is not None),
                    (script, digits, m, remainder, actual, extracted))
            counts["domain_comparisons"] += 1
            if actual is not None:
                expected = value(low) + Fraction(3, 2)**j * remainder
                require(value(actual) == expected, "output value")
                counts["accepted_outputs"] += 1
                digest.update(f"{script}:{x}:{expected}\n".encode())
        for digits in product(range(3), repeat=3):
            d = value(digits)
            x = m + 2**h * d
            source = expansion(x)
            require(source is not None, "domain construction")
            actual = apply_word(script, source)
            require(actual is not None, "constructed acceptance")
            require(value(actual) == value(low) + Fraction(3, 2)**j * d,
                    "constructed output")
            counts["constructed_domain_points"] += 1
        if h:
            for n in range(min(48, 2**(h - 1))):
                source = expansion(Fraction(n))
                require(source is not None, "ordinary representation")
                actual = apply_word(script, source)
                require((actual is not None) == (n == m), "small-source erasure")
                if actual is not None:
                    require(value(actual) == value(low), "erased suffix output")
                counts["erasure_controls"] += 1
    counts["digest"] = digest.hexdigest()
    counts["scope"] = "finite exact domain and output checks only"
    print(json.dumps(counts, sort_keys=True))


if __name__ == "__main__":
    main()
