"""Exact finite checks for WORD_LOSS and ATOMS. No asymptotic tests."""

from collections import Counter
from fractions import Fraction as Q
from itertools import combinations
from math import comb


def check(condition):
    if not condition:
        raise AssertionError("word or terminal identity failed")


def binomial(s, t):
    return Q(comb(s, t), 1 << s) if 0 <= t <= s else Q(0)


def forward(n, k):
    # Compare the binary word construction against the explicit forward map.
    sums = Counter()
    counts = Counter()
    trit_base = 3 ** k
    step_base = 1 << n
    loss = Q(0)
    for positions in combinations(range(n), k):
        c = 0
        for i in positions:
            c = 3 * c + (1 << i)
        x = (-c * pow(trit_base, -1, step_base) - 1) % step_base + 1
        y = x
        for i in range(n):
            check((y & 1) == (i in positions))
            y = (3 * y + 1) // 2 if y & 1 else y // 2
        check(1 <= y <= trit_base and step_base * y == trit_base * x + c)
        sums[y] += Q(1, x)
        counts[y] += 1
        if y > 2:
            term = Q(c, x * (trit_base * x + c))
            check(term >= 0 and term == Q(1, x) - Q(trit_base, step_base * y))
            loss += term
    return sums, counts, loss


def inverse(y, n, k):
    # All arrivals, including whole laps.
    layer = [(y, 0)]
    rows = []
    forcing = []
    for j in range(n + 1):
        current = [Counter(), Counter()]
        source = [Counter(), Counter()]
        following = []
        for x, q in layer:
            current[0][q] += Q(1, x)
            corrected = Q(3 ** q, y << j)
            current[1][q] += corrected
            following.append((2 * x, q))
            has_odd = x % 3 == 2
            if has_odd:
                following.append(((2 * x - 1) // 3, q + 1))
            source[0][q] += Q(3 * has_odd, 2 * x - 1) - Q(1, 2 * x)
            source[1][q] += corrected * Q(3 * has_odd - 1, 2)
        rows.append(current)
        forcing.append(source)
        layer = following
    for kind in (0, 1):
        acc = Q(0)
        for u in range(n, -1, -1):
            initial = sum(value * binomial(n - u, k - q) for q, value in rows[u][kind].items())
            check(initial + acc == rows[n][kind][k])
            if u:
                acc += sum(value * binomial(n - u, k - 1 - q) for q, value in forcing[u - 1][kind].items())
    return rows[n][0][k], rows[n][1][k]


if __name__ == "__main__":
    checks = 0
    for n in range(2, 11, 2):
        k = n // 2
        raw, counts, loss = forward(n, k)
        compare = Q(0)
        p = binomial(n, k)
        clipped = Q(0)
        for y in range(1, 3 ** k + 1):
            unweighted, corrected = inverse(y, n, k)
            check(raw[y] == unweighted)
            check(corrected == Q(3 ** k * counts[y], (1 << n) * y))
            if y > 2:
                compare += unweighted - corrected
            clipped += p * min(Q(1), corrected / p) ** 2
            checks += 2 * (n + 1)
        check(loss == compare)
        print("Grade", k, "positive loss", float(loss), "clipped square", float(clipped))
    print("Stopped terminal vector identities", checks)
