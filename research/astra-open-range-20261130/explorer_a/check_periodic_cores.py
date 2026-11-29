"""Check actual maximal periodic intervals, valuations, and inverse gap coordinates."""

from fractions import Fraction
from itertools import product


def shortcut(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def raw_window(bits):
    """Realize the prescribed backwards bits on a positive integer path."""
    # Forward affine prefix T^i(n) = (3^a n + c) / 2^i.
    residue = a = c = 0
    for i, bit in enumerate(reversed(bits)):
        value = (3**a * residue + c) >> i
        if value % 2 != bit:
            residue += 1 << i
        c = 3**bit * c + bit * (1 << i)
        a += bit
    states = [residue + (4 << len(bits))]
    for bit in reversed(bits):
        if states[-1] % 2 != bit:
            raise ArithmeticError("parity realization")
        states.append(shortcut(states[-1]))
    return states[::-1]


def v2(value):
    def on_integer(n):
        n = abs(n)
        if n == 0:
            raise ValueError("valuation of zero")
        return (n & -n).bit_length() - 1

    value = Fraction(value)
    return on_integer(value.numerator) - on_integer(value.denominator)


def maximal_intervals(bits, cycle):
    intervals = []
    period = len(cycle)
    for phase in range(period):
        start = 0
        for clock in range(1, len(bits) + 2):
            if clock <= len(bits) and bits[clock - 1] == cycle[(phase - clock) % period] % 2:
                continue
            if clock - 1 - start > period:
                intervals.append((start, clock - 1, phase))
            start = clock
    return sorted(intervals)


def inspect(bits, cycle):
    states = raw_window(bits)
    grade = [0]
    for bit in bits:
        grade.append(grade[-1] + bit)
    period = len(cycle)
    intervals = maximal_intervals(bits, cycle)
    for (a0, b0, _), (a1, b1, _) in zip(intervals, intervals[1:]):
        if not (a0 < a1 and b0 < b1 and b0 - a1 < period):
            raise ArithmeticError(("interval overlap", bits, cycle, intervals))

    cores = [(a, a + period, b, p) for a, b, p in intervals if a > 0]
    if not cores:
        return 0, 0
    q = cores[-1][1]
    prev, prev_ref = 0, 0
    prev_w = Fraction(states[0])
    row = [2**q * states[0]]
    for a, start, end, phase in cores:
        def reference(t):
            return cycle[(phase - t) % period]

        def w(t):
            return Fraction(3**grade[t] * (states[t] - reference(t)), 2**t)

        if v2(w(a)) != -a or w(a) != w(start) or w(start) != w(end):
            raise ArithmeticError(("core constancy or valuation", bits, cycle, a, start, end))

        correction = ggrade = 0
        for bit in bits[prev:start]:
            correction = 2 * correction + bit * 3**ggrade
            ggrade += bit
        gap = start - prev
        n = 2**gap * prev_ref - correction - 3**ggrade * reference(start)
        if not n or abs(n) > (2 * max(map(abs, cycle)) + 1) * 6**gap:
            raise ArithmeticError(("gap numerator size", bits, cycle, start))
        z = Fraction(3**grade[prev] * n, 2**start)
        if prev_w + z != w(end):
            raise ArithmeticError(("gap coordinate difference", bits, cycle, start))
        row.append(2 ** (q - start) * 3**grade[prev] * n)
        prev, prev_ref, prev_w = end, reference(end), w(end)

    total = sum(row)
    if not total or total != 2**q * prev_w or total % 3**grade[prev]:
        raise ArithmeticError(("terminal sum", bits, cycle))
    return len(cores), int(len(cores) >= 2)


def main():
    cycles = ((1, 2), (-5, -7, -10))
    for cycle in cycles:
        if tuple(map(shortcut, cycle)) != cycle[1:] + cycle[:1]:
            raise ArithmeticError(("invalid comparison fixture", cycle))
    counts = [0, 0, 0]
    for word in product((0, 1), repeat=12):
        for cycle in cycles:
            n, multiple = inspect(word, cycle)
            counts[0] += 1
            counts[1] += n
            counts[2] += multiple
    for cycle in cycles:
        for offset in range(len(cycle)):
            word = tuple(
                cycle[(offset - t) % len(cycle)] % 2 ^ (t in (2, 19, 36, 81, 127))
                for t in range(1, 151)
            )
            n, multiple = inspect(word, cycle)
            if n < 3:
                raise ArithmeticError(("weak long fixture", cycle, n))
            counts[0] += 1
            counts[1] += n
            counts[2] += multiple
    if counts[0] != 8197 or counts[2] < 100:
        raise ArithmeticError(("lost fixture coverage", counts))
    print(f"{counts[0]:,} windows; {counts[1]:,} noninitial cores; "
          f"{counts[2]:,} multicore windows passed.")
    print("References include the positive 1-2 cycle and the signed -5 cycle as a phase-overlap control.")


if __name__ == "__main__":
    main()
