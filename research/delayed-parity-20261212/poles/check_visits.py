"""Exact finite tests of the sign extraction and arrival marks in VISITS."""

from fractions import Fraction as F


def signs():
    cases = 0
    for n in range(2, 6):
        a = {j: 4 ** (j + 2) for j in range(2, n + 1)}
        bs = {(j, i): 2 * a[i] + (j - 1) * (i + 16)
              for i in range(2, n + 1) for j in range(2, i + 1)}
        width = max(bs.values())
        den = 1 << width
        digits = [den]
        for j in range(2, n + 1):
            digits.append((den >> a[j]) + sum(den >> bs[j, i] for i in range(j, n + 1)))
        values = [sum(digits[j] for j in range(n) if mask >> j & 1)
                  for mask in range(1 << n)]
        for index, t in enumerate(values):
            assert ((t << a[n]) % den) << (a[n] + n + 15) <= den
            for selection in range(0, 1 << n, 2):
                q = (1 << a[n]) + sum(1 << (bs[j, n] - 1)
                                      for j in range(2, n + 1) if selection >> (j - 1) & 1)
                half = ((index & selection).bit_count() & 1) * (den >> 1)
                error = (q * t - half) % den
                assert min(error, den - error) << (n + 12) <= den * n
                cases += 1
        for mask in range(1, 1 << n):
            if mask > 1 and mask & 1:
                continue
            p = values[mask]
            for t in values:
                # Angle in turns much less than the threshold for cos >= 0.99.
                assert 100 * min(t % p, (-t) % p) <= p
    return cases


def hits(x, y):
    seen = set()
    while x != y:
        if x % 2:
            if x in seen:
                return None
            seen.add(x)
            x = 3 * x + 1
        x //= 2
    return seen


def weight(x, y, marked):
    s = hits(x, y)
    return F(0) if s is None else F((-1) ** len(s & marked), x)


def test_arrivals():
    totals = 0
    for y in (1, 3, 5, 7, 11, 17):
        for marked in ({1, 5, 23}, {3, 7}, {17}, set()):
            for n in (18, 47, 160):
                d = [F(0)]
                lhs = weight(y, y, marked)
                for x in range(1, 3 * n + 1):
                    d.append(d[-1] + weight(x, y, marked))
                    lhs -= weight(x, y, marked) / 2
                    if x % 3 == 2 and (2 * x - 1) // 3 != y:
                        lhs += weight((2 * x - 1) // 3, y, marked)
                assert 2 * lhs == 2 * d[2 * n] - d[n] - d[3 * n]
                totals += 1
    return totals


if __name__ == "__main__":
    print("Truncated digit tests", signs(), "signed arrival identities", test_arrivals())
