"""Exact check of the finite witness in SPLIT. No prime conjecture is tested."""

from itertools import product
from math import comb, factorial, gcd, lcm


def require(ok):
    if not ok:
        raise ArithmeticError("failed exact cluster control")


def power(poly, r, n):
    """Coefficients through degree n-1 using A (A^r)' = r A' (A^r)."""
    values = [poly[0] ** r]
    for m in range(1, n):
        num = sum(
            ((r + 1) * j - m) * poly[j] * values[m - j]
            for j in range(1, min(m + 1, len(poly)))
        )
        val, rem = divmod(num, m * poly[0])
        require(rem == 0)
        values.append(val)
    return values


def multiply(p, q, n):
    return [
        sum(p[i] * q[j - i] for i in range(max(0, j - len(q) + 1), min(len(p), j + 1)))
        for j in range(n)
    ]


def admissible(h):
    return all(len({a % p for a in h}) < p for p in range(2, len(h) + 1))


def check_split_lemma():
    # The subset-sum gap formula, with reductions in the capacities.
    cases = 0
    for a in product(range(5), repeat=5):
        sums = {0}
        for v in a:
            sums |= {t + v for t in sums}
        ordered = sorted(sums)
        largest = max([0] + [y - x for x, y in zip(ordered, ordered[1:])])
        b = sorted(a)
        gap = max([0] + [v - sum(b[:j]) for j, v in enumerate(b)])
        require(gap == largest)
        for j in range(len(a)):
            c = sorted((*a[:j], 0, *a[j + 1 :]))
            reduced = max([0] + [w - sum(c[:i]) for i, w in enumerate(c)])
            require(2 * sum(c) + reduced <= 2 * sum(b) + gap)
        cases += 1
    return cases


def check_congruence():
    # Compatibility and period in (5)-(6) of BILINEAR.
    cases = 0
    for a, b, bp in product(range(1, 7), repeat=3):
        if gcd(a, b * bp) != 1:
            continue
        for l, lp in product(range(1, 10), repeat=2):
            if gcd(l, a * b) != 1 or gcd(lp, a * bp) != 1:
                continue
            for rb, rbp in product(range(1, b + 1), range(1, bp + 1)):
                if gcd(rb, b) != 1 or gcd(rbp, bp) != 1:
                    continue
                period = a * lcm(b, bp)
                roots = [
                    m
                    for m in range(period)
                    if (m * l - 1) % a == (m * lp - 1) % a == 0
                    and (m * l - rb) % b == (m * lp - rbp) % bp == 0
                ]
                g = gcd(b, bp)
                compatible = (lp - l) % a == 0 and (rb * lp - rbp * l) % g == 0
                require(len(roots) == int(compatible))
                if compatible:
                    h = (lp - l) // a
                    s = gcd(g, rb - rbp)
                    require(h % s == 0)
                    require(period * (lp - l) * g == a * a * b * bp * h)
                cases += 1
    return cases


def witness():
    h = (
        0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36, 42, 48, 50, 56, 62, 68, 72,
        78, 86, 90, 96, 98, 102, 110, 116, 120, 128, 132, 138, 140, 146, 152,
        156, 158, 162, 168, 176, 182, 186, 188, 198, 200, 210, 212, 216, 230,
        240, 242, 246, 252, 260, 266, 270, 272, 278, 282,
    )
    k, n, z = 57, 700, 2
    require(len(set(h)) == k and max(h) - min(h) == 282 and admissible(h))
    d = n // 2
    g = [
        (10000 * (200 * n + 37 * (2 * j + 1))) // (52 * n + 100 * k * (2 * j + 1))
        for j in range(d)
    ] + [0]
    head = [sum(g[:j]) for j in range(d + 1)]
    tail = [sum(a * a for a in g[j:]) for j in range(d + 1)]
    A = [g[j] ** 2 - g[j - 1] ** 2 for j in range(d + 1)]
    B = [head[j] * (g[j] - g[j - 1]) for j in range(d + 1)]
    C = power(A, k - 1, n)
    D = multiply(C, A, n)
    E = multiply(C, B, n)
    I = sum(D[j] * (n - j) ** k for j in range(n))
    J = 2 * sum(
        ((n - j) * D[j] + (k + 1) * E[j]) * (n - j) ** k for j in range(n)
    )
    loss = 0
    for q in range(2, k):
        r = k - 1 - q
        end = (n + q) // (q + 1)
        coeff = power(A, r, end)
        V = [sum(coeff[i] * (s - i) ** r for i in range(s)) for s in range(end + 1)]
        for s in range(end):
            length = (n - (q + 1) * s - q * z + 2 * q) // (2 * q + 1)
            if length <= 0 or s + z >= d:
                break
            require(0 <= V[s] <= V[s + 1] and length <= d)
            loss += (
                comb(k - 1, q) * (factorial(k + 1) // factorial(r))
                * (V[s + 1] - V[s]) * tail[s + z] ** q * head[length] ** 2
            )

    denominator = (k + 1) * n * I
    require(I > 0 and 0 <= loss < J)
    require(n * k * (J - loss) > (4 * n + z) * denominator)
    # Report floors, all in millionths, with no floating point conversion.
    return tuple(
        10**6 * value // denominator for value in (k * J, k * loss, k * (J - loss))
    )


if __name__ == "__main__":
    print("subset gap cases", check_split_lemma())
    print("congruence cases", check_congruence())
    print("raw score, loss bound, certified lower score in millionths", witness())
