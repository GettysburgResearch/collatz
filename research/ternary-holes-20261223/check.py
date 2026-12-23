"""Finite arithmetic checks for the ternary-hole notes. Run with python -B check.py."""

from collections import Counter
from fractions import Fraction as F


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def iterate(x, n):
    for _ in range(n):
        x = step(x)
    return x


def marks(m):
    out = {}
    odd = 0
    while m not in out:
        out[m] = (len(out), odd)
        odd += m % 2
        m = step(m)
    return out


def arrivals(a, table):
    """Earlier arrivals are allowed only at strictly larger mark indices."""
    odd, limit = 0, len(table)
    visited = set()
    while a not in visited and limit:
        if a in table:
            t, q = table[a]
            if t < limit:
                limit = t
                yield t, len(visited), odd - q
        visited.add(a)
        odd += a % 2
        a = step(a)


def minimum(word, h):
    q = r = qr = 0
    for i in range(1, h + 1):
        q += (word >> (i - 1)) & 1
        if 3 ** (q - qr) < 2 ** (i - r):
            r, qr = i, q
    d = 0
    while 3 ** (d + qr + 1) <= 2**r:
        d += 1
    return r, d, qr


def count_check(h=15):
    tables = [marks(m) for m in (1, 27, 32, 41, 97, 871)]
    direct, binary = Counter(), Counter()
    transfers = 0
    for a in range(2**h):
        x, word = a, 0
        for i in range(h):
            word |= (x % 2) << i
            x = step(x)
        r, d, q = minimum(word, h)
        direct[r, d] += 1
        binary[minimum(a, h)[:2]] += 1
        if not a:
            continue
        y = iterate(a, r)
        assert (2 * y - h) * 3**d <= 2 ** (h + 1)
        for table in tables:
            triples = list(arrivals(a, table))
            assert len(triples) <= 2
            for t, length, excess in triples:
                if excess > h:
                    assert length > h and excess > q
                    assert (t, length - r, excess - q) in arrivals(y, table)
                    transfers += 1
    assert binary == direct
    print("Starts:", 2**h - 1, "mark tables:", len(tables), "transfers:", transfers)


def classes_check():
    for m in range(3, 2048, 2):
        x = 3 * m + 1
        length = 1
        for i in range(1, 65):
            g, = (g for g in (2, 4, 6) if 2**g * x % 9 == 4)
            x = (2**g * x - 1) // 3
            length += g
            assert x % 3 == 1 and x > 3 * m + 1
            if i == 1:
                continue
            j = i - 1
            d, num, den = 0, x, 1
            while num >= m * den:
                num, den = 2 * num - den, 3 * den
                d += 1
                assert num % 3 != 0
            assert d <= 8 * j + 12
            # Solve the final trit congruence, then replay the whole suffix.
            u = -num * pow(2, -(length - 1 + d), den) % den
            z = x + 2 ** (length - 1) * u
            for _ in range(d):
                assert (2 * z - 1) % 3 == 0
                z = (2 * z - 1) // 3
    print("Witness classes:", 1023 * 63)


def density_check(depth=5):
    """Sum ALL gaps via a geometric series for each residue of the gap."""
    row = [F(1)]
    for r in range(1, depth + 1):
        size = len(row)
        period = 2 * size
        mod = 3 * size
        assert pow(2, period, mod) == 1
        coeff = [(pow(2, g, mod), F(9 * 4 ** (period - g), 4**period - 1))
                 for g in range(1, period + 1)]
        new = []
        for x in range(mod):
            val = sum((w * row[((a * x - 1) // 3) % size]
                       for a, w in coeff if a * x % 3 == 1), F(0))
            assert (val > 0) == (x % 3 != 0)
            new.append(val)
        for x in range(size):
            assert sum(new[x::size]) == 3 * row[x]
        assert max(new) <= 2 * F(9, 4)**r
        row = new
    print("Tilted density checked through depth", depth, "including all gaps")


def window_check(tmax=4, n=5):
    # Every crossing 10*3^i >= 9*2^(b+S_i) through n uses at most this budget.
    budget = (10 * 3**n // 9).bit_length() - 1

    def crosses(z, used, i):
        if i and 10 * 3**i >= 9 * 2**used:
            return True
        if i == n:
            return False
        for g in range(1, budget - used + 1):
            num = 2**g * z - 1
            if num % 3 == 0 and crosses(num // 3, used + g, i + 1):
                return True
        return False

    good = []
    for residue in range(0, 3**n, 3):
        if not any(crosses(2**b * (residue + 1) - d - 1, b, 0)
                   for b in range(2, budget)
                   for d in range(2, 2 * (2**b - 1) // 3 + 1, 2)):
            good.append(residue)
    assert len(good) * 243 >= 31 * 3**n
    mod = 3 ** (tmax + n)
    target = (3**tmax * (good[0] + 1) * pow(2, -tmax, mod) - 1) % mod
    k = next(k for k in range(32, 32 + mod) if pow(2, k, mod) == target)
    m = 2**tmax * (2**k + 1) // 3**tmax - 1
    assert m % 3**n == good[0]
    assert all(iterate(m, t) % 2 for t in range(tmax))
    assert iterate(m, tmax) == 2**k

    # Independently prune the inverse tree when even all remaining B cannot hit.
    def safe(x, remaining):
        if x < m:
            return False
        if (x + 1) * 2**remaining >= (m + 1) * 3**remaining:
            return True
        return safe(2 * x, remaining) and (
            (2 * x - 1) % 3 != 0 or safe((2 * x - 1) // 3, remaining - 1))

    assert all(safe(iterate(m, t), t + n) for t in range(tmax + 1))
    print("Safe residues:", len(good), "of", 3**n, "terminating example T, N, k:",
          tmax, n, k)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Rerun without optimization to enable assertions")
    count_check()
    classes_check()
    density_check()
    window_check()
