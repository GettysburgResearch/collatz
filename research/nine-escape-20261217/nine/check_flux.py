"""Exact finite controls for FLUX.md. Run with python3 -B check_flux.py."""
from fractions import Fraction as F
from itertools import product

from check_transfer import require


def next_mass(previous):
    """Unnormalized trit mass h_{n+1}. Geometric tails are summed exactly."""
    m0 = len(previous)
    m = 3 * m0
    period = 2 * m0
    den = (1 << period) - 1
    require(pow(2, period, m) == 1)
    entries = []
    for y in range(m):
        row = F(0)
        for g in range(1, period + 1):
            v = (y << g) - 1
            if v % 3 == 0:
                row += 3 * previous[(v // 3) % m0] * (1 << (period - g))
        entries.append(row / den)
    require(sum(entries) == m)
    return entries


def full_gap_words(n):
    """Independent expansion with all gaps reduced at the final modulus."""
    m = 3**n
    period = 2 * m // 3
    totals = [0] * m
    for gaps in product(range(1, period + 1), repeat=n):
        z = s = 0
        for i, g in enumerate(gaps):
            s += g
            z += 3**i * pow(2, -s, m)
        totals[z % m] += m << (period * n - s)
    den = ((1 << period) - 1)**n
    return [F(x, den) for x in totals]


def harmonic(h, end):
    return sum(h[y % len(h)] / y for y in range(1, end + 1, 2))


def boundary(previous, current, end, cut):
    """Check the finite boundary identity before taking the endpoint limit."""
    m = len(previous)
    full = harmonic(current, end)
    initial = harmonic(previous, end)
    boundary_sum = F(0)
    loss = F(0)
    for x in range(1, max(end, ((end << cut) - 1) // 3) + 1, 2):
        v = 3 * x + 1
        g = (v & -v).bit_length() - 1
        y = v >> g
        weight = previous[x % m] / x
        included = y <= end and g <= cut
        boundary_sum += weight * (int(included) - int(x <= end))
        if included:
            loss += weight / v
    # For g>cut factor out 2^{-cut} and continue with target 2^cut*y.
    tail = sum(current[(y << cut) % (3 * m)] / (y << cut)
               for y in range(1, end + 1, 2))
    require(full - initial == boundary_sum - loss + tail, m, end, cut)


def check():
    rows = [[F(1)]]
    expansions = splits = lifts = 0
    for n in range(1, 6):
        values = next_mass(rows[-1])
        rows.append(values)
        m = len(values)
        if n <= 3:
            require(values == full_gap_words(n), n)
            expansions += (2 * m // 3)**n
        odd_lift = [y if y % 2 else y + m for y in range(m)]
        require(sorted(odd_lift) == list(range(1, 2 * m, 2)))
        require(harmonic(values, 2 * m) == sum(values[y] / odd_lift[y]
                                               for y in range(m)))
        lifts += m
        for end in (1, 2, 9, 16, 31, 80):
            for cut in (1, 2, 4, 7):
                boundary(rows[-2], values, end, cut)
                splits += 1
    return expansions, lifts, splits


if __name__ == "__main__":
    words, residues, identities = check()
    print(f"Complete gap expansions: {words}, odd lifts: {residues}")
    print(f"Finite boundaries with exact tail: {identities}")
