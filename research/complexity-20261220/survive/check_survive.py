"""Integer checks for the phase, carry compression, arrivals, and ordinary clocks.

Run with Python 3.10+ and assertions enabled. No extrapolation is made from
these small parameters to the ineffective asymptotic estimates.
"""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import comb


def step(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def word(x, length):
    bits = []
    for _ in range(length):
        bits.append(x & 1)
        x = step(x)
    return bits, x


def data(bits):
    count = numerator = 0
    positive = True
    for i, bit in enumerate(bits):
        if bit:
            count += 1
            numerator = 3 * numerator + (1 << i)
        positive &= 3**count > 1 << (i + 1)
    return count, numerator, positive


def centered(x, modulus):
    return (x + modulus // 2) % modulus - modulus // 2


def phase_checks():
    t = 10
    swaps = 0
    for x in range(1 << t):
        w, y = word(x, t)
        q, numerator, _ = data(w)
        assert y << t == 3**q * x + numerator
        assert x == (-numerator * pow(3, -q, 1 << t)) % (1 << t)
        for s, trits in [(0, 0), (2, 3), (4, 1)]:
            modulus = 3 ** (q + trits)
            shift = pow(2, -(t + s), modulus)
            theta_num = (shift * numerator) % modulus
            d, rem = divmod((theta_num << s) - y, 3**q)
            assert rem == 0
            assert (3**q * d + y) % (1 << s) == 0
            assert ((d << t) + x) % (3**trits) == 0
            # Probe labels use the ideal angle (remove the affine error).
            ideal_num = (x + (d << t)) % ((1 << (t+s)) * 3**trits)
            ideal_den = (1 << (t+s)) * 3**trits
            for low, width in [(2, 2), (6, 1), (8, 2)]:
                scale = (3**trits) << (t + s - low - width)
                observed = ((ideal_num * scale % ideal_den) << width) // ideal_den
                assert observed == ((x >> low) & ((1 << width)-1))
            for i in range(0, t, 2):
                if w[i:i+2] != [1, 0]:
                    continue
                v = w[:i] + [0, 1] + w[i+2:]
                _, new_num, _ = data(v)
                b = 1 + trits + sum(w[:i])
                base = 3**b
                g = centered(pow(2, -(t + s - i), base), base)
                assert (shift * (new_num - numerator) - g * (modulus // base)) % modulus == 0
                swaps += 1
    # For well-separated intervals the product polynomial has no collisions.
    frequencies = [h0 + (3 << 9) * h1 + (3 << 15) * h2
                   for h0, h1, h2 in product(range(-20, 21), range(-4, 5), range(-4, 5))]
    assert len(frequencies) == len(set(frequencies))
    print(f"Phase and CRT decoding on {1 << t} words, {swaps} mixed swaps")
    print(f"Separated probe frequencies {len(frequencies)}")


def partition(centers, start, stop):
    lasts = {centers[i]: i for i in range(start, stop)}
    parts = []
    while start < stop:
        end = lasts[centers[start]]
        parts.append((start, end))
        start = end + 1
    return parts


def carry_checks():
    n = 8
    a = [36 - 2 * i for i in range(n)]
    masks = [[(0, n)], [(0, 3), (5, n)]]
    samples = loops = 0
    for increments in product(range(3), repeat=n-1):
        b = [2]
        for inc in increments:
            b.append(b[-1] + inc)
        mod = [3**x for x in b]
        shifts = [pow(2, -x, m) for x, m in zip(a, mod)]
        for h in [-5, -1, 1, 2, 4]:
            g = [centered(h * shift, m) for shift, m in zip(shifts, mod)]
            u = [x << y for x, y in zip(g, a)]
            active = [14 * abs(x) > m for x, m in zip(g, mod)]
            z = []
            for i in range(n-1):
                digit, rem = divmod(g[i+1] - 4 * g[i], mod[i])
                assert not rem and abs(digit) <= 6
                assert not digit or active[i] or active[i+1]
                z.append(digit)
            for mask in masks:
                for start, stop in mask:
                    parts = partition(u, start, stop)
                    assert len(parts) <= 2 * sum(active[start:stop]) + 1
                    assert len({u[c] for c, _ in parts}) == len(parts)
                    difference = sum((z[e] * mod[e]) << a[e+1] for _, e in parts[:-1])
                    assert difference == u[stop-1] - u[start]
                    for c, e in parts:
                        assert u[c] == u[e]
                        loops += int(any(u[i] != u[c] for i in range(c+1, e)))
                    samples += 1
    assert loops > 0
    print(f"Carry reconstruction on {samples} intervals, {loops} erased excursions")


def pinned_arrival_check():
    """A synthetic nontrivial transition for (7)-(9), not an asymptotic sample."""
    m, w, x0 = 16, 1, 300
    n = x0 + 100 * m + 30
    a = [2 * (n - i) + 10 for i in range(n)]
    b = [3000 + i for i in range(n)]
    power = 3 ** b[x0]
    jump = power << a[x0+1]
    left = -((jump + (1 << (a[0]-1))) >> a[0]) << a[0]
    right = left + jump
    h = right + 3 ** b[-1]
    for i in (0, x0, x0+1, n-1):
        center = centered(h * pow(2, -a[i], 3**b[i]), 3**b[i]) << a[i]
        assert center == (left if i <= x0 else right)
    assert (h - left) % power == 0 and (h - left) % (3 * power) != 0
    modulus = 3 ** (100 * m)
    possible = {}
    for x in range(x0-2*m, x0+2*m+1):
        y = x + w
        coeff = centered(((h - left) // power) * pow(2, -a[y], modulus), modulus)
        if 0 < abs(coeff) <= 9**w:
            possible[x] = left + ((power * coeff) << a[y])
    assert possible[x0] == right
    for start in possible:
        dates = [x for x in possible if start <= x < start + m]
        assert len({possible[x] for x in dates}) == 1
        assert max(dates) - min(dates) <= 2 * w
    print(f"Synthetic change at {x0}, compatible dates in 65-date search {sorted(possible)}")


def alignment_check(x, w, y, m, length, counts):
    """Check the aligned relation on the first owner's arrival at y."""
    v, end = word(m, length)
    assert end == y and m < x
    t = len(w)
    a, ap = max(t - length, 0), max(length - t, 0)
    u, left = w[a:], word(x, a)[1]
    up, right = v[ap:], word(m, ap)[1]
    q, d, _ = data(u)
    qp, dp, _ = data(up)
    g = qp - q
    c = Fraction(dp - d, 3**q)
    assert left == Fraction(3)**g * right + c
    counts["early" if a else "late" if ap else "equal"] += 1
    if not ap and 0 <= g <= sum(w[:a]):
        assert c.denominator == 1
        assert (2**a * c.numerator - data(w[:a])[1]) % 3**g == 0
        counts["congruence"] += 1
    for e, f in zip(u, up):
        assert c.denominator & 1
        assert (c.numerator & 1) == (e ^ f)
        g += e - f
        c = (3**e * c + e - Fraction(3)**g * f) / 2
        left, right = step(left), step(right)
        assert left == Fraction(3)**g * right + c
    assert left == right == y and g == c == 0


def profile_checks():
    """Exact integer versions of the two minimum splittings in Profile §2."""
    limit = 40
    pos = [[1]]
    neg = [[1]]
    lifted = [[1]]  # start at height 1-p, after one odd departure
    cells = 0

    def extend(row, sign, padding):
        bits = [0] + row + [0]
        return [(bits[j] + bits[j+1]) *
                (sign * (3**(j+padding) - 2**(len(row)+padding)) > 0)
                for j in range(len(row)+1)]

    for n in range(1, limit+1):
        pos.append(extend(pos[-1], 1, 0))
        neg.append(extend(neg[-1], -1, 0))
        lifted.append(extend(lifted[-1], 1, 1))
        for q in range(n+1):
            full = shifted = recurrence = 0
            for i in range(n+1):
                j = n - i
                for a in range(max(0, q-j), min(i, q)+1):
                    b = q - a
                    mass = neg[i][a] * pos[j][b]
                    full += mass
                    if 3**(a+1) > 2**(i+1):
                        shifted += mass
                    if 3**b > 2**j:
                        recurrence += pos[i][a] * comb(j, b)
            assert full == comb(n, q)
            assert shifted == lifted[n][q]
            assert recurrence == n * pos[n][q]
            cells += 1
    print(f"Positive recurrence and both minimum splittings on {cells} count cells")
    return [sum(row) for row in pos]


def ordinary_counts(positive_counts):
    """Enumerate every launch below 2^20 and all smaller incoming clocks."""
    horizons = (12, 16, 20)
    # For x=1 the whole forward orbit is {1, 2}.
    assert (step(1), step(2)) == (2, 1)
    seen = {1, 2}
    owner = {1: (1, 0), 2: (1, 1)}
    counts = Counter()
    hist = {(t, group): [0]*32 for t in horizons for group in ("G", "A")}
    for x in range(2, 1 << max(horizons)):
        fresh = []
        y = x
        while y not in seen:
            assert len(fresh) < 10000, "a full orbit was not certified"
            fresh.append(y)
            y = step(y)
        # The earlier seen set is forward closed. Thus the first entry into
        # it gives the exact first meeting with any smaller launch.
        seen.update(fresh)
        if x < 1 << min(horizons):
            for i, y in enumerate(fresh):
                owner[y] = (x, i)
        y = x
        for i in range(1, max(horizons)+1):
            y = step(y)
            if y <= x:
                break
            if i not in horizons or x >= 1 << i:
                continue
            f = sum(e << j for j, e in enumerate(word(y, 2)[0]))
            label = 4 * (x >> (i-3)) + f
            hist[i, "G"][label] += 1
            if len(fresh) > i:
                hist[i, "A"][label] += 1
            elif i == min(horizons):
                w, _ = word(x, i)
                alignment_check(x, w, y, *owner[y], counts)
    print("Arrival counts at t=12", dict(sorted(counts.items())))
    print("t group all top-000 minimum-cell maximum-cell (3 leading + 2 future bits)")
    for (t, group), row in hist.items():
        if group == "G":
            assert sum(row) == positive_counts[t]
        print(t, group, sum(row), sum(row[:4]), min(row), max(row))
    assert all(counts[key] > 0 for key in ("early", "equal", "late", "congruence"))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Re-enable assertions")
    phase_checks()
    carry_checks()
    pinned_arrival_check()
    ordinary_counts(profile_checks())
