"""Finite algebra and endpoint checks for SHELLS.md and LAGTAILS.md."""
from collections import Counter
from itertools import combinations, product
from fractions import Fraction


def check(condition, *witness):
    if not condition:
        raise ArithmeticError(witness)


def path(x, length):
    y, clock, offset = x, 0, 0
    out = [(y, clock, offset)]
    for i in range(1, length + 1):
        v = 3 * y + 1
        gap = (v & -v).bit_length() - 1
        y = v >> gap
        clock, offset = clock + gap, 3 * offset + (1 << clock)
        check(clock >= i and (y << clock) == 3**i * x + offset, x, i)
        out.append((y, clock, offset))
    return out


def check_pairs():
    paths = {x: path(x, 28) for x in range(1, 4096, 2)}
    checked = positive = skipped = 0
    for n in range(1, 24):
        by_target = {}
        for x, tape in paths.items():
            y, a, c = tape[n]
            base = by_target.setdefault(y, x)
            if base == x:
                continue
            _, b, e = paths[base][n]
            m = a - b
            factor = Fraction(2)**m
            for j in (n, n + 1, n + 5):
                z, az, cz = tape[j]
                v, av, cv = paths[base][j]
                check(v == z and az - av == m, x, n, j)
                check(cz == factor * cv + 3**j * (factor * base - x), x, n, j)
            checked += 1
            positive += int(m > 0)
        for tape in paths.values():
            prior = 2 * (n - 1) - tape[n - 1][1]
            current = 2 * n - tape[n][1]
            skipped += int(current > prior + 1)
    check(skipped == 0 and positive > 0)
    return checked, positive


def cone(tape):
    s = 0
    for i, gap in enumerate(tape, 1):
        s += gap
        if 4 * s < 7 * i:
            return False
    return True


def strict(tape):
    s = 0
    for i, gap in enumerate(tape, 1):
        s += gap
        if 4 * s >= 7 * i:
            return False
    return True


def check_cuts():
    tested = ties = 0
    for n in range(9):
        for tape in product(range(1, 5), repeat=n):
            score = [0]
            for gap in tape:
                score.append(score[-1] + 4 * gap - 7)
            best = max(score)
            d = max(j for j, value in enumerate(score) if value == best)
            eligible = [j for j in range(n + 1)
                        if cone(tape[:j][::-1]) and strict(tape[j:])]
            check(eligible == [d], tape, eligible, d)
            check(3**d <= 2**sum(tape[:d]), tape)
            tested += 1
            ties += int(score.count(best) > 1)
    check(ties > 0)
    return tested, ties


def check_central():
    count = 0
    peaks = []
    for d in range(1, 10):
        q = 3**d
        words = Counter()
        seen = set()
        for cuts in combinations(range(1, 2*d), d - 1):
            totals = (0,) + cuts + (2*d,)
            gaps = tuple(b - a for a, b in zip(totals, totals[1:]))
            if not cone(gaps):
                continue
            numerator = sum(3**(i-1) << (2*d-totals[i])
                            for i in range(1, d+1))
            y = numerator * pow(4**d, -1, q) % q
            if y % 2 == 0:
                y += q
            x, rem = divmod(4**d * y - numerator, q)
            check(rem == 0 and x > 0 and x % 2 == 1 and y % 3 != 0, d, gaps)
            z, clock, offset = path(x, d)[-1]
            check((z, clock, offset) == (y, 2*d, numerator), gaps)
            check((x, y) not in seen, x, y)
            seen.add((x, y))
            current, weight = y, Fraction(1)
            for gap in gaps:
                prior, rem = divmod((current << gap) - 1, 3)
                check(rem == 0 and prior % 2 == 1, gaps, current)
                weight *= Fraction(3 * prior, 3 * prior + 1)
                current = prior
            check(current == x and weight / x == Fraction(q, 4**d * y), gaps)
            count += 1
            words[y] += 1
        peaks.append(max(words.values()))
    return count, peaks


if __name__ == '__main__':
    print('coincident pairs, positive clock differences', check_pairs())
    print('cuts, ties', check_cuts())
    print('central words, peak multiplicities', check_central())
