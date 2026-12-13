"""Reproduce the order arithmetic and test a small sample of actual return maps."""
from math import gcd
from random import Random


def walk(n, j, d):
    q = 0
    for _ in range(n):
        if j & 1:
            j = 3*j+d
            q += 1
        j //= 2
    return q, j


def arithmetic():
    tests = 0
    for n in range(2, 10):
        for k in range(1, n):
            D = 2**n - 3**k
            if D <= 0:
                continue
            for c in (1, 5, 7, 11, 25):
                d = c*D
                R = 3**k * pow(2, -n, d) % d
                for l in range(1, 11):
                    M = pow(R, l, d)
                    count = sum((M-1)*a % d == 0 for a in range(d))
                    assert count == gcd(d, 2**(n*l) - 3**(k*l))
                    tests += 1
    print("order identities", tests)


def sample():
    rng = Random(239)
    for r in (1, 5, 7, 11):
        k = 60
        n = 2*k
        D = 2**n - 3**k
        assert D % r == 0
        d = r*D
        R = 3**k * pow(2, -n, d) % d
        assert pow(R, r, d) == 1
        assert all(pow(R, i, d) != 1 for i in range(1, r))
        hits = 0
        for _ in range(100):
            a = rng.randrange(d)
            while gcd(a, d) != 1:
                a = rng.randrange(d)
            rows = [a, a+d, a+2*d]
            for _ in range(10):
                outputs = [walk(n*r, x, d) for x in rows]
                if all(x == rows[0] and q == r*k for q, x in outputs):
                    # Directly check that this is a primitive cycle.
                    y = rows[0]
                    for t in range(1, n*r+1):
                        _, y = walk(1, y, d)
                        assert (y == rows[0]) == (t == n*r)
                    hits += 1
                    break
                rows = [x for _, x in outputs]
        print("multiple", r, "period", n*r, "observed", hits, "of 100")


if __name__ == "__main__":
    arithmetic()
    sample()
