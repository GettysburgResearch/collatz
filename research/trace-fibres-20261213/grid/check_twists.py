"""Exact two-list search for the two signs in TWISTS. Python 3.10+."""
from collections import Counter
from math import gcd


def lists(n):
    table = [[0]]
    for i in range(n):
        nxt = [row.copy() for row in table] + [[]]
        for q, row in enumerate(table):
            nxt[q+1].extend(3*C + 2**i for C in row)
        table = nxt
    return table


def mobius(r):
    out = 1
    for p in range(2, r+1):
        if r % p == 0:
            if r % (p*p) == 0:
                return 0
            r //= p
            out *= -1
    return out


def brute(period, grade, d):
    D = 2**period - 3**grade
    return sum((d*C) % D == 0 for C in lists(period)[grade])


def phases(n, k, sign, table):
    """Rooted primitive words of length 2n and grade 2k, denominator dividing d."""
    M, B = 2**n, 3**k
    d, test = M + sign*B, M - sign*B
    total = 0
    # Concatenation gives 3^q C + M F for the intercept numerator.
    # The denominator divides d iff the complementary factor divides it.
    for q, row in enumerate(table):
        if not 0 <= 2*k-q <= n:
            continue
        hist = Counter((-M*F) % test for F in row)
        coeff = pow(3, q, test)
        total += sum(hist[coeff*C % test] for C in table[2*k-q])
    if n <= 8:
        assert total == brute(2*n, 2*k, d)
    g = gcd(2*n, 2*k)
    for r in range(2, g+1):
        if g % r == 0 and (mu := mobius(r)):
            total += mu*brute(2*n//r, 2*k//r, d)
    assert total >= 0 and total % (2*n) == 0
    return total


if __name__ == "__main__":
    print("n,k,minus_cycles,plus_cycles")
    for n in range(2, 21):
        table = lists(n)
        for k in range(1, n):
            if 3**k >= 2**n or (n > 8 and k*2 != n):
                continue
            a, b = [phases(n, k, s, table)//(2*n) for s in (-1, 1)]
            print(n, k, a, b, sep=",")
