"""Exact finite trit identity and spacing controls for SIBLINGS.md."""

from collections import defaultdict
from itertools import combinations, combinations_with_replacement, product


def require(condition):
    if not condition:
        raise AssertionError


def rows(top):
    """Represent W and Delta by integer arrays with a common denominator."""
    previous, denominator = [1], 1
    increments = []
    for k in range(1, top + 1):
        modulus = 3**k
        period = 2 * (modulus // 3)
        factor = (1 << period) - 1
        row = []
        for r in range(modulus):
            total = 0
            for g in range(1, period + 1):
                x, rem = divmod((r << g) - 1, 3)
                if rem == 0:
                    total += previous[x % len(previous)] << (period - g)
            row.append(3 * total)
        denominator *= factor
        require(sum(row) == denominator * modulus)
        derivative = [val - factor * previous[r % len(previous)]
                      for r, val in enumerate(row)]
        increments.append((derivative, denominator))
        require(all(sum(derivative[r::len(previous)]) == 0
                    for r in range(len(previous))))
        # The new scaled row f_k at -1 is at least one.
        require((row[-1] << k) >= 3**k * denominator)
        previous = row
    return increments


def inverse(y, gaps):
    """Invert chronological odd steps. A return of zero means illegal."""
    for g in reversed(gaps):
        y, rem = divmod((y << g) - 1, 3)
        if rem:
            return 0
    return y


def refinement(increments, j, ell):
    fine, fine_den = increments[j + ell]
    inner, inner_den = increments[ell]
    period = 2 * 3**(j + ell)
    outer_den = ((1 << period) - 1)**j
    count = 0
    for y in range(1, 3**j + 1):
        grouped = defaultdict(int)
        for gaps in product(range(1, period + 1), repeat=j):
            x = inverse(y, gaps)
            if not x:
                continue
            n = sum(gaps)
            key = x % len(inner), pow(2, n, len(inner))
            grouped[key] += 3**j << (period * j - n)
        for s in range(len(inner)):
            lhs = fine[(y + 3**j * s) % len(fine)]
            rhs = sum(weight * inner[(x + slope * s) % len(inner)]
                      for (x, slope), weight in grouped.items())
            require(lhs * inner_den * outer_den == rhs * fine_den)
            count += 1
    return count


def spacing_and_shift():
    """Finite gap lists with repeated elapsed times and common odd endpoints."""
    count = cohorts = multiple = 0
    for j in range(1, 5):
        pool = defaultdict(list)
        for gaps in product(range(1, 9), repeat=j):
            n = sum(gaps)
            if n > 17:
                continue
            intercept, total = 0, 0
            for g in gaps:
                intercept = 3 * intercept + (1 << total)
                total += g
            modulus = 3**j
            residue = intercept * pow(2, -n, modulus) % modulus
            for y in range(residue + (residue % 2 == 0) * modulus,
                           401, 2 * modulus):
                x = inverse(y, gaps)
                require(x > 0 and (y << n) - intercept == modulus * x)
                pool[y].append((n, x, intercept))
        for y, entries in pool.items():
            n0, x0, _ = min(entries)
            cohorts += 1
            matches = 0
            previous = {}
            for n, x, intercept in sorted(entries):
                # V_w = intercept / 3^j. At one n, V is decreasing in x.
                if n in previous:
                    require(previous[n] - intercept >= 3**j)
                previous[n] = intercept
                d = n - n0
                s0 = -(x0 + 1) * pow(2, -n0, 3**30)
                shifted = x - ((x0 + 1) << d)
                require((x + (s0 << n) - shifted) % 3**30 == 0)
                require(shifted % 2 == 1)
                matches += int(shifted == -1)
                count += 1
            require(matches >= 1)
            multiple += int(matches >= 2)
    return count, cohorts, multiple


def raw_dates():
    tests = even = 0
    for ell in (1, 2, 3):
        modulus = 3**(ell + 1)
        order = 2 * 3**ell
        logs = {pow(2, t, modulus): t for t in range(order)}
        require(len(logs) == order)
        for x in range(1, 130, 2):
            if (x + 1) % 3 == 0:
                continue
            y = x
            j = 0
            records = []
            for i in range(1, 450):
                if y % 2:
                    j += 1
                    y = (3*y + 1) // 2
                else:
                    y //= 2
                records.append((j, y))
            for start in (1, 15, 30):
                tau = next(i for i, (j, y) in enumerate(records, 1)
                           if j == start)
                for shift in (1, -1, 5, 11):
                    a = logs[(-(x+1) * pow(shift, -1, modulus)) % modulus]
                    t = tau + (a - tau) % order
                    j, y = records[t-1]
                    require(start <= j < start + order)
                    require(((shift << t) + x + 1) % modulus == 0)
                    # Invert after cutting off the trailing halvings.
                    z, gaps = x, []
                    for _ in range(j):
                        v = 3*z + 1
                        g = (v & -v).bit_length() - 1
                        gaps.append(g)
                        z = v >> g
                    b = (y & -y).bit_length() - 1
                    require(z << b == y)
                    require(gaps[-1] > b and sum(gaps) == t + b)
                    gaps[-1] -= b
                    require(inverse(y, gaps) == x)
                    tests += 1
                    even += int(b > 0)
    return tests, even


def negative_output(gaps):
    """Return the numerator from -1 at denominator 2^(total duration)."""
    numerator, duration = -1, 0
    for g in gaps:
        numerator = 3 * numerator + (1 << duration)
        duration += g
    return numerator, duration


def lacunary():
    count = 0
    # Check each partial denominator and congruence of (21) on a
    # ternary unit shift. Only modular powers are needed.
    for depth in range(1, 8):
        modulus = 3**depth
        logs = {pow(2, t, modulus): t for t in range(2 * 3**(depth-1))}
        for gaps in product((1, 2, 3), repeat=depth):
            output, elapsed = negative_output(gaps)
            z = output * pow(2, -elapsed, modulus) % modulus
            # x is a fixed positive odd input with 3 | x, so z-x is a unit.
            x = 3
            n = logs[(z-x) % modulus]
            numerator = 0
            power = 0
            extras = 0
            for distance, gap in enumerate(reversed(gaps)):
                if gap == 1:
                    continue
                level = 3**distance
                require(((pow(2, n, level) + x + 1) * (1 << power)
                         - numerator) % level == 0)
                extras += gap - 1
                new_power = distance + extras
                numerator = ((numerator << (new_power - power))
                             + ((1 << (gap-1)) - 1) * 3**distance)
                power = new_power
                require(numerator % 2 == 1)
            require(numerator << elapsed == (output + (1 << elapsed)) << power)
            require(((pow(2, n, modulus) + x + 1) * (1 << power)
                     - numerator) % modulus == 0)
            count += 1
    return count


def sparse_words():
    words = classes = ties = selected = 0
    for depth in range(2, 12):
        by_output = defaultdict(set)
        for excess in range(9):
            for choices in combinations_with_replacement(range(depth), excess):
                gaps = [1] * depth
                for i in choices:
                    gaps[i] += 1
                num, total = negative_output(gaps)
                require(total == depth + excess)
                key = num << (8 - excess)
                require(total not in by_output[key])
                by_output[key].add(total)
                words += 1
        for durations in by_output.values():
            weights = [1 << (depth + 8 - d) for d in durations]
            require(sum(weights) < 2 * max(weights))
            classes += 1
            ties += int(len(weights) > 1)

    # Distinct trit outputs and the discrete logarithm date selection.
    ell = 10
    modulus = 3**(ell + 1)
    order = 2 * 3**ell
    logs = {pow(2, t, modulus): t for t in range(order)}
    for depth in range(3, 9):
        for excess in range(min(depth, 4)):
            seen = set()
            for choices in combinations(range(depth-1), excess):
                gaps = [1 + (i in choices) for i in range(depth)]
                num, total = negative_output(gaps)
                padded, later = negative_output([1] * 6 + gaps)
                require(later == total + 6 and padded == num << 6)
                z = num * pow(2, -total, modulus) % modulus
                require(z % 3 == 2)
                # x0=3 is used solely for the congruence.
                t = logs[(z-3) % modulus]
                require((3 + pow(2, t, modulus)) % modulus == z)
                require(t not in seen)
                seen.add(t)
                selected += 1
    return words, classes, ties, selected


if __name__ == "__main__":
    increments = rows(5)
    print("refinements", sum(refinement(increments, j, ell)
                             for j in (1, 2) for ell in (1, 2)))
    print("paths, coarse targets, multiple matches", spacing_and_shift())
    print("raw dates, cuts before the odd site", raw_dates())
    print("negative words, outputs, ties, sparse lifts", sparse_words())
    print("sparse numerator and partial congruences", lacunary())
