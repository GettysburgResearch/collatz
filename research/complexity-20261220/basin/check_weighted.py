"""Finite identities used in WEIGHTED. No limit theorem is tested numerically."""
from collections import Counter
from math import log

from check_flow import cutoff_table, first_drop, first_label


if not __debug__:
    raise RuntimeError("Run without -O so the checks are active")


def plogp(x):
    return x*log(x) if x else 0


def entropy(rows):
    return -sum(plogp(k) for k in rows.values())


def changes(n):
    table = cutoff_table(n)
    total = 0
    for r in range(2, len(table)):
        a = table[r][r]
        b = table[r][first_drop(r)]
        current = plogp(a+b)-plogp(a)-plogp(b)
        assert abs(current-entropy(table[r])+entropy(table[r-1])) < 1e-7
        total += current
    assert abs(total-entropy(table[-1])+entropy(table[1])) < 1e-6
    return len(table)-2


def shift(n):
    lo, hi = 1 << n, 2 << n
    labels = {x:first_label(x, 23) for x in range(lo, hi)}
    samples = 0
    for i in range(n):
        if not n <= 3*i <= 2*n:
            continue
        signs = Counter()
        for x in range(lo, hi):
            bit = (x >> i) & 1
            y = x ^ (1 << i)
            signs[bit, labels[x] != labels[y]] += 1
        assert signs[0, True] == signs[1, True]
        for d in (1, 2, 5):
            if d >= 1 << i:
                continue
            mismatches = 0
            for x in range(lo, hi):
                y = x ^ (1 << i)
                if (x+d) ^ (1 << i) != y+d:
                    mismatches += 1
                    assert (x ^ (x+d)) & (1 << i)
                samples += 1
            assert mismatches == d*(1 << (n-i))
    return samples


def powers(k):
    m = 3**k
    values = {pow(2, i, m) for i in range(2*m//3)}
    assert values == {i for i in range(m) if i % 3}


if __name__ == "__main__":
    print("Finite entropy changes", sum(changes(n) for n in range(2, 10)))
    print("Shifted toggle checks", sum(shift(n) for n in range(7, 14)))
    for k in range(1, 11):
        powers(k)
    print("Ternary unit periods through ten trits")
