"""Finite integer and character identities for MEETING. No asymptotic fit."""

from cmath import exp, pi


def update(x):
    return (3*x+1)//2 if x % 2 else x//2


def phase(x):
    height = 0
    for _ in range(10000):
        if x == 1:
            return height
        height += 1-2*(x % 2)
        x = update(x)
    raise ValueError("finite check exceeded its trajectory range")


def record(x, cutoff):
    j = q = 0
    p = phase(x)
    assert phase(update(x)) == p + 2*(x % 2)-1
    first = None
    while j < cutoff or x not in (1, 2):
        if j == cutoff:
            first = (q, x)
        q += x % 2
        x = update(x)
        j += 1
        if x in (1, 2):
            assert int(x == 2) == p+2*q-j
    if first is None:
        first = (q, x)
    return first, p


def check(n):
    (q1, x1), p1 = record(2**n, 5*n)
    for a in range(2**n, 2**(n+1)):
        (q2, x2), p2 = record(a+1, 5*n)
        if (q1, x1) == (q2, x2):
            assert p1 == p2
        if x1 == x2:
            assert (p1-p2) % 2 == 0
        if x1 <= 2 and x2 <= 2:
            assert (x1 != x2) == bool((p1-p2) % 2)
            assert ((q1, x1) != (q2, x2)) == (p1 != p2)
        for k in (2, 3, 5, 7):
            corr = sum(exp(2j*pi*j*(p1-p2)/k) for j in range(k))/k
            assert abs(corr-int((p1-p2) % k == 0)) < 1e-11
        (q1, x1), p1 = (q2, x2), p2
    return 2**n


if __name__ == "__main__":
    total = sum(check(n) for n in range(1, 13))
    print(f"checked {total} adjacent pairs, {4*total} finite class means")

