"""Finite positive-odd and reversed ternary identities for TRACE, LATTICES and RESOLVENT."""
from fractions import Fraction as Q
from itertools import combinations


def require(value):
    if not value:
        raise AssertionError("trace control failure")


def advance(x):
    z = 3 * x + 1
    g = (z & -z).bit_length() - 1
    return z >> g, g


def odd_part(x):
    return x // (x & -x)


def inverse_rows():
    rows = 0
    # Source and terminal cutoffs are both checked on the same finite set.
    for k in range(1, 6):
        d = 3 ** k
        seen = set()
        for sums in combinations(range(1, 14), k):
            total = sums[-1]
            n = sum(3 ** i << (total - v) for i, v in enumerate(sums))
            z = (n * pow(2, -total, d)) % d
            if z % 2 == 0:
                z += d
            for y in range(z, 352, 2 * d):
                x, rem = divmod((y << total) - n, d)
                require(rem == 0 and x > 0 and x % 2 == 1)
                if x > 8001:
                    continue
                require(x not in seen)
                seen.add(x)
                current = x
                v = Q(1)
                elapsed = 0
                for i in range(k):
                    v *= Q(3 * current, 3 * current + 1)
                    current, g = advance(current)
                    elapsed += g
                    require(sums[-1-i] + elapsed - g == total)
                require(current == y and elapsed == total)
                require(v == 1 - Q(n, y << total))
                require(Q(d, (y << total) - n) == Q(1, x))
                # RESOLVENT (1), (4), with several rational parameters.
                r = Q(n, 1 << total)
                for w in (Q(1, 100), Q(1, 2), Q(1), Q(3)):
                    u = v * Q(3 * y, 3 * y + 1)
                    left = (v / (1 + w - v) - u / (1 + w - u)) / x
                    den = r + w * y
                    right = Q(d, 1 << total) * (1 / den - 1 / (den + (1 + w) / 3))
                    require(left == right)
                rows += 1
        expected = set()
        for x in range(1, 8002, 2):
            y = x
            elapsed = 0
            for _ in range(k):
                y, g = advance(y)
                elapsed += g
            if y <= 351 and elapsed <= 13:
                expected.add(x)
        require(seen == expected)
    return rows


def telescoping():
    # Identity (5) using a finite domain of potential successor inputs.
    bound = 480
    signed = {}
    first = {}
    correction_rows = 0
    laps = 0
    for x in range(1, bound + 1):
        y = odd_part(x)
        used = set()
        elapsed = 0
        earlier = {}
        v = Q(1)
        for k in range(14):
            if y not in used:
                p = (2 * x - 1) // 3 if x % 3 == 2 else 0
                index = k, y
                delta = (Q(1, p) if p else 0) - Q(1, 2 * x)
                signed[index] = signed.get(index, Q(0)) + delta
                # Repeat exclusion at the first cyclic predecessor.
                if p == y:
                    signed[index] -= Q(1, y)
                first[index] = first.get(index, Q(0)) - Q(1, 2 * x)
                if p:
                    z = p
                    avoiding = True
                    for _ in range(k+1):
                        avoiding &= z != y
                        z, _ = advance(z)
                    require(z == y)
                    if avoiding:
                        first[index] += Q(1, p)
                used.add(y)
                earlier[y] = (k, v)
            else:
                # For this finite census all repeated odd states are 1.
                j, v0 = earlier[y]
                require(y == 1 and v == v0 * Q(3, 4) ** (k-j))
                laps += 1
            if x % 2:
                require(v == Q((3 ** k) * x, y << elapsed))
                correction_rows += 1
            v *= Q(3 * y, 3 * y + 1)
            y, g = advance(y)
            elapsed += g
    require(first == signed)
    return len(signed), laps, correction_rows


if __name__ == "__main__":
    count = inverse_rows()
    n, l, j = telescoping()
    print(f"Global trace: {count} reversed histories, {n} first-visit cells,"
          f" {l} repeated visits, {j} correction rows")
