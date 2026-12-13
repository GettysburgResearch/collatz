"""Exact controls for FIBRES.md. Run python3 -B check_fibres.py."""
from collections import Counter
from fractions import Fraction

from check_current import require, step


def tree(y, depth):
    # Label relative to this stopping address. Distinct inverse dates
    # are kept separate, even if the forward orbit might revisit y.
    row = [(y, 0)]
    labels, recurrence, inequalities = 0, 0, 0
    for r in range(depth + 1):
        counts = Counter()
        charge = Counter()
        nxt = []
        for x, a in row:
            z, product = x, Fraction(1)
            for _ in range(r):
                if z & 1:
                    product *= Fraction(3 * z, 3 * z + 1)
                z = step(z)
            require(z == y)
            require(x / product == Fraction(y * 2 ** r, 3 ** a))
            labels += 1
            counts[a] += 1
            charge[a] += 3 * int(x % 3 == 2) - 1
            nxt.append((2 * x, a))
            if x % 3 == 2:
                nxt.append(((2 * x - 1) // 3, a + 1))

        following = Counter(a for _, a in nxt)
        for a in range(r + 2):
            # Clear factor 2^(r+1)y from the G update.
            prev = (counts[a - 1] + charge[a - 1]) * 3 ** (a - 1) if a else 0
            require(3 ** a * following[a] == 3 ** a * counts[a] + prev)
            recurrence += 1
        for h in [1, 2, 3, 9]:
            left = sum((3 ** (a + h) * counts[a]
                        - 3 ** (a + 2 * h) * counts[a + h]) ** 2
                       for a in range(-h, r + 1))
            right = (9 ** h - 3 ** h) * sum(9 ** a * count
                                            for a, count in counts.items())
            require(left >= right)
            inequalities += 1
        row = nxt
    return labels, recurrence, inequalities


if __name__ == '__main__':
    values = [tree(y, 14) for y in range(1, 64)]
    for name, column in zip(["Stopped labels", "Fibre recurrences",
                             "Integer lower bounds"], zip(*values)):
        print(name + ":", sum(column))
