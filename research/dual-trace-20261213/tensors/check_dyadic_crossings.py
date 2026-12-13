"""Exact, finite checks for DYADIC_CROSSINGS.md. Standard library only."""
from fractions import Fraction as F
from itertools import product


def require(test, *args):
    if not test:
        raise ArithmeticError(args)


def affine(bits):
    a, b = F(1), F(0)
    for bit in bits:
        a, b = 3**bit * a / 2, (3**bit * b + bit) / 2
    return a, b


def telescope(y, depth):
    total = F(0)
    checked = 0
    for k in range(depth + 1):
        survival = cost = F(0)
        for bits in product(range(2), repeat=k):
            a, b = affine(bits)
            h = a * y + b
            c = a * y / h
            survival += c
            cost += c / (3 * h + 1)
            checked += 1
        require(total + survival / (2**k) == 1, y, k)
        total += cost / (2 ** (k + 1))
    return checked


def trit(x, d):
    require(x.denominator % 3 != 0, x)
    return x.numerator % (3**d) == 0


def peel(q, bits, d, bound, atom):
    """Image of one positive diagonal atom after the outer fair bits.

    The left side samples the image directly. The right side samples
    the initial atom on the smaller grid with the real cutoff pulled back.
    """
    a, b = affine(bits)
    size = 2 ** len(bits)
    power = 3 ** sum(bits)
    target = a * atom + b
    left = F(0)
    selected = []
    for m in range(1, bound + 1):
        v = F(m, q * size)
        if v > target and trit(v - target, d):
            left += F(3**d, 2 * q * size) / (v * (3 * v + 1))
            selected.append(m)
    right = F(0)
    decoded = []
    offset = q * size * b
    require(offset.denominator == 1, offset)
    for n in range(1, (bound - int(offset)) // power + 1):
        y = F(n, q)
        if y > atom and trit(y - atom, d - sum(bits)):
            v = a * y + b
            right += F(3 ** (d - sum(bits)), 2 * q) / y * (a * y / v) / (3 * v + 1)
            decoded.append(int(offset) + power * n)
    require(selected == decoded and left == right, q, bits, d, atom)
    return len(selected)


def crossing(values, lo, hi):
    cap = max(y - x for x, y in zip(values, values[1:]))
    j = next(t for t, x in enumerate(values) if x >= hi)
    i = max(t for t in range(j) if values[t] <= lo)
    require(all(lo < x < hi for x in values[i + 1 : j]), values, lo, hi)
    require((j - i) * cap >= hi - lo, values, lo, hi)


def main():
    fair = sum(telescope(x, 7) for x in (F(1, 5), F(1), F(27), F(107, 7)))
    words = hits = 0
    for k in range(5):
        for bits in product(range(2), repeat=k):
            for q in (1, 5, 7):
                for d in (k, k + 1):
                    for atom in (F(1, 2), F(1), F(8, 5)):
                        hits += peel(q, bits, d, 200, atom)
                        words += 1
    paths = 0
    for increments in product((-4, 1, 3), repeat=8):
        x = [0]
        for step in increments:
            x.append(x[-1] + step)
        for sign in (-1, 1):
            signed = [sign * v for v in x]
            if signed[-1] >= 5:
                crossing(signed, 0, 5)
                paths += 1
    print(f"fair words {fair}, peeling tests {words}, matched grid terms {hits}, crossings {paths}")


if __name__ == "__main__":
    main()
