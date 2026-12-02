"""Construct a prefix cover for (0111)^79 and independently verify every meeting."""
from collections import Counter
from functools import cache


WORD = "0111"
COPIES = 79
LOOKAHEAD = 28


def trajectory(n, ticks):
    odd = 0
    for _ in range(ticks):
        if n % 2:
            n = 3 * n + 1
            odd += 1
        n //= 2
    return odd, n


@cache
def three_power(exponent):
    return 3**exponent


def expose(forms, digit):
    result = {}
    for (grade, constant), age in forms.items():
        value = constant + three_power(grade) * digit
        odd = value % 2
        following = ((3 * value + 1) if odd else value) // 2
        result[grade + odd, following] = age
    return result


def certificate():
    text = WORD * COPIES
    prefix = 0
    left, right = {}, {}
    for age in range(len(text) + 1):
        left[trajectory(prefix, age)] = age
        right[trajectory(prefix + 1, age)] = age
        if age < len(text):
            prefix = 2 * prefix + int(text[age])
    leaves = []

    def visit(lower, upper, bits, low):
        if bits >= 4 and low % 16 == 7:
            return
        overlap = lower.keys() & upper.keys()
        if overlap:
            key = min(overlap)
            leaves.append((bits, low, lower[key], upper[key]))
            return
        if bits == LOOKAHEAD:
            raise ValueError(("uncovered", bits, low))
        for digit in (0, 1):
            visit(expose(lower, digit), expose(upper, digit),
                  bits + 1, low + (digit << bits))

    visit(left, right, 0, 0)
    return leaves


def verify(leaves):
    text = WORD * COPIES
    partition = {}
    for bits, low, l_age, r_age in leaves:
        if not 0 <= low < 2**bits or bits > LOOKAHEAD:
            raise ValueError("invalid residue")
        if low % 2**min(bits, 4) == 7 % 2**min(bits, 4):
            raise ValueError("unexpected pilot cylinder")
        key = bits, low
        if key in partition:
            raise ValueError("repeated cylinder")
        partition[key] = True
        # Reconstruct each endpoint as an ordinary integer from raw digits.
        # After age+bits steps its slope in the free high part is 3^grade.
        for base in (low, low + 2**bits):
            x = int(text[:l_age] or "0", 2) + (base << l_age)
            y = int(text[:r_age] or "0", 2) + (base << r_age) + 1
            if trajectory(x, bits+l_age) != trajectory(y, bits+r_age):
                raise ValueError(("invalid meeting", key, l_age, r_age))
    partition[4, 7] = True
    for bits, low in partition:
        for h in range(bits):
            if (h, low % 2**h) in partition:
                raise ValueError("overlapping cylinders")
    total = sum(2**(LOOKAHEAD - h) for h, _ in partition)
    if total != 2**LOOKAHEAD:
        raise ValueError("incomplete prefix cover")


if __name__ == "__main__":
    witnesses = certificate()
    verify(witnesses)
    print("word", WORD, "copies", COPIES, "maximum exposed bits", max(x[0] for x in witnesses))
    print("opposite-age meeting cylinders", len(witnesses))
    print("cylinder counts by depth", sorted(Counter(x[0] for x in witnesses).items()))
    print("uncertified starting cylinder n mod 16 = 7")
