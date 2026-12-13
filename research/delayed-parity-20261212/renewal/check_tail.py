"""Exact finite controls for LOWER_TAIL.md."""

from fractions import Fraction as F
from math import comb

from check_grade import need, step, tree


def check_fold(n, X, rows):
    """Recover the uniform and reciprocal rows by visits to 4."""
    uniform = [F(0)] * (n + 1)
    reciprocal = [F(0)] * (n + 1)
    for x in range(3, int(X) + 1):
        h, y = 0, x
        for _ in range(n):
            h += y % 2
            y = step(y)
        if y <= 2:
            uniform[h] += 1 / X
            if 4 * x > 3 * X:
                reciprocal[h] += F(1, x)
    seen = 0
    for t in range(n):
        j = n - t
        l = (j - 1) // 2
        a = 2 if j % 2 else 1
        for x, h in rows[t]:
            U = F(x * 3**h, 4 << t)
            q = h + l
            exp_b = F(1 << n, 3**q) / X
            exp_v = exp_b * a * U * F(3, 4)**l
            need(exp_v == x / X)
            if exp_v <= 1:
                uniform[q] -= exp_v / x
                if exp_v > F(3, 4):
                    reciprocal[q] -= F(1, x)
                seen += 1
    need(not any(uniform) and not any(reciprocal))
    return seen


def check_ratios():
    count = 0
    for n in range(3, 80):
        for k in range(1, n // 2 + 1):
            p = F(comb(n, k), 1 << n)
            paired = F(comb(n - 2, k - 1), 1 << (n - 2))
            single = F(comb(n - 1, k), 1 << (n - 1))
            need(paired / p == F(4 * k * (n - k), n * (n - 1)))
            need(single / p == F(2 * (n - k), n))
            r = F(k, n - k)
            for d in range(k + 1):
                need(F(comb(n, k - d), 1 << n) <= p * r**d)
                count += 1
    return count


if __name__ == "__main__":
    hits = list(tree(17))
    tested = sum(check_fold(n, X, hits) for n in range(2, 19)
                 for X in (F(250), F(1111, 4), F(4), F(116, 3)))
    need(tested > 0)
    print("Reconstructed visits and binomial ratios", tested, check_ratios())
