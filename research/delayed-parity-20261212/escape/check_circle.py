"""Finite arithmetic controls for CIRCLE and BANDS. Python 3.11+."""

from fractions import Fraction
from itertools import product
from math import floor, prod


def check(condition):
    if not condition:
        raise ArithmeticError("digit identity failed")


def order(n, p):
    result = 0
    while n % p == 0:
        n //= p
        result += 1
    return result


def sign_changes():
    """Differences in the three inverse fibers and their U multipliers."""
    count = [0, 0, 0]
    n = 5
    for b in (2, 3, 5, 6, 10, 12, 15, 30, 35, 36, 70):
        a = order(b, 2)
        c = order(b, 3)
        g = b // (2**a * 3**c)
        for e in product(range(2), repeat=n):
            if g > 1:
                m = g**n
                v = 1
                for t in range(n):
                    v = v * 3**e[t] * pow(2, -1, m) % m
                    check(v == 3**sum(e[:t + 1]) * pow(2, -t - 1, m) % m)
                    count[0] += 1
            # A dyadic difference at the origin, propagated backwards.
            m = 2**n
            y = {0: 1}
            for i in range(n):
                y[-i - 1] = 2 * y[-i] * pow(3, -e[-i - 1], m) % m
            check(y[-n] == 0)
            for t in range(n + 1):
                if a * t > n:
                    break
                # Start at the preceding date and end at the origin.
                k = -a * t
                check((b**t * y[0] - (b // 2**a)**t *
                       3**sum(e[n + k:]) * y[k]) % m == 0)
                count[1] += 1
        for gaps in product((1, 2, 3), repeat=n):
            # A triadic difference at the origin, propagated forwards.
            m = 3**n
            y = [1]
            for gap in gaps:
                y.append(3 * y[-1] * pow(2, -gap, m) % m)
            check(y[-1] == 0)
            for t in range(n + 1):
                if c * t > n:
                    break
                k = c * t
                check((b**t * y[0] - (b // 3**c)**t *
                       2**sum(gaps[:k]) * y[k]) % m == 0)
                count[2] += 1
    return tuple(count)


def clipped(increments, cap):
    """Backward width update versus optimization over disjoint intervals."""
    d = 0
    paid = 0
    for h in reversed(increments):
        paid += max(0, d + h - cap)
        d = max(0, min(cap, d + h))
    best = [0]
    for j in range(1, len(increments) + 1):
        best.append(max(best[-1],
                        max(best[k] + sum(increments[k:j]) - cap
                            for k in range(j))))
    check(paid == best[-1])


def clipping():
    count = 0
    for v in product((-3, -1, 0, 2), repeat=6):
        for b in range(6):
            clipped(v, b)
            count += 1
    return count


def trace(x, n, m):
    states = [x]
    for _ in range(n):
        bit = x % 2
        x = (3**bit * x + bit) // 2
        states.append(x)
    v = [floor(y / m) for y in states]
    r = [y - m * z for y, z in zip(states, v)]
    return states, v, r


def shifted_crt():
    count = 0
    # Exact, including a non-integral M.
    for m in (Fraction(4), Fraction(19, 3), Fraction(71, 5)):
        for x in range(1, 257):
            n = 9
            states, v, r = trace(x, n, m)
            for center in range(n + 1):
                moduli = []
                residues = []
                for direction in (1, -1):
                    final = (n if direction == 1 else 0)
                    t = center
                    # P V_t = Q V_center + E.
                    p, q, e = 1, 1, 0
                    while t != final:
                        u = t + direction * min(3, abs(t - final))
                        low, high = sorted((u, t))
                        delta = high - low
                        p0 = 2**delta
                        q0 = 3**sum(s % 2 for s in states[low:high])
                        c0 = p0 * states[high] - q0 * states[low]
                        k = p0 * v[high] - q0 * v[low]
                        check(p0 * r[high] + m * k == q0 * r[low] + c0)
                        check(0 <= c0 <= p0 * q0)
                        if direction == -1:
                            p0, q0, k = q0, p0, -k
                        e = q0 * e + p * k
                        p, q = p * p0, q * q0
                        t = u
                        check(p * v[t] == q * v[center] + e)
                    moduli.append(p)
                    residues.append(-e * pow(q, -1, p) % p)
                a, b = moduli
                i, j = residues
                z = i + ((j - i) * pow(a, -1, b) % b) * a
                check(z == v[center] % prod(moduli))
                count += 1
    return count


if __name__ == "__main__":
    print("inverse-fiber multipliers", sign_changes())
    print("truncated variation", clipping())
    print("center readings", shifted_crt())
