"""Exact finite trit identity and spacing controls for SIBLINGS.md."""

from collections import defaultdict
from itertools import product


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
    for y in range(1, 3**j + 1, 2):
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


if __name__ == "__main__":
    increments = rows(5)
    print("refinements", sum(refinement(increments, j, ell)
                             for j in (1, 2) for ell in (1, 2)))
    print("paths, coarse targets, multiple matches", spacing_and_shift())
