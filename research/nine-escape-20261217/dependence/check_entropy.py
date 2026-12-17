"""Finite checks for ENTROPY.md. Run with Python 3.11 or newer."""
from collections import defaultdict
from decimal import Decimal as D, getcontext
from itertools import product
from math import comb, factorial

getcontext().prec = 70
LN2, LN3 = D(2).ln(), D(3).ln()


def check(condition, *witness):
    if not condition:
        raise ArithmeticError(witness)


def histogram_entropy(k, t):
    """Exact formula evaluated in high-precision decimal."""
    mean_log_fact = sum(
        comb(k, j) * (t - 1) ** (k - j) * D(factorial(j)).ln()
        for j in range(k + 1)
    ) / t**k
    return (k * D(t).ln() - D(factorial(k)).ln() + t * mean_log_fact) / LN2


def check_table():
    rows = ((2, '6', '.409'), (3, '4.5', '.223'),
            (8, '4', '.084'), (255, '3.375', '.00213'))
    results = []
    for k, width, bound in rows:
        s = (D(width) / 3).ln() / LN3
        b = max(D(0), s + LN2 / LN3 - 1)
        if abs(b) < D('1e-60'):
            b = D(0)
        h, h3 = histogram_entropy(k, 2), histogram_entropy(k, 3)
        check(h > 0 and h3 > 2 * h - 1 and h3 < 2 * h, k, h, h3)
        e = ((s - 2 * b) * h + b * h3) / k
        check(e + D('1e-7') < D(bound), k, e, bound)
        results.append((k, f'{e:.10f}'))
    return results


def check_histograms():
    count = 0
    for t in (2, 3):
        laws = [a for a in product(range(t + 1), repeat=t) if sum(a) == t]
        for k in (1, 2, 3):
            upper = histogram_entropy(k, t)
            for rows in product(laws, repeat=k):
                hist = {tuple([0] * t): 1}
                for row in rows:
                    new = defaultdict(int)
                    for u, weight in hist.items():
                        for i, z in enumerate(row):
                            if z:
                                v = list(u)
                                v[i] += 1
                                new[tuple(v)] += z * weight
                    hist = new
                check(sum(hist.values()) == t**k, rows)
                p = [D(w) / t**k for w in hist.values()]
                entropy = -sum(x * x.ln() for x in p) / LN2
                check(entropy <= upper + D('1e-60'), rows, entropy)
                if all(a == (1,) * t for a in rows):
                    check(abs(entropy - upper) < D('1e-60'), rows)
                count += 1
    return count


def check_endpoints():
    count = 0
    for n in range(1, 8):
        q = [(i * LN2 / LN3).to_integral_value(rounding='ROUND_FLOOR')
             for i in range(n + 1)]
        powers = [3 ** int(v - u) for u, v in zip(q, q[1:])]
        for marks in product((2, 4, 6), repeat=n):
            a, b = 1, 0
            for i, (power, mark) in enumerate(zip(powers, marks)):
                a, b = power * a, power * (b + 2**i * mark)
            first = -b * pow(a, -1, 2**n) % (2**n)
            ends = []
            for start in (first, first + 2**n):
                value = start
                for power, mark in zip(powers, marks):
                    value, rem = divmod(power * (value + mark), 2)
                    check(rem == 0, marks, start)
                ends.append(value)
            check(ends[1] - ends[0] == a and 2**n <= 3 * a, marks, ends)
            count += 1
    return count


if __name__ == '__main__':
    print('limiting exponents', check_table())
    print('histograms', check_histograms(), 'endpoint pairs', check_endpoints())
