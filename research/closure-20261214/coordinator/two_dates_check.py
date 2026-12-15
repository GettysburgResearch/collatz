"""Exact checks for TWO_DATES. No large-n estimates are assumed."""
from fractions import Fraction
from functools import lru_cache


def T(x):
    return (x if x % 2 == 0 else 3*x+1)//2


@lru_cache(None)
def row(n, y):
    if n == 0:
        return Fraction(1, y), Fraction(), Fraction()
    c, d, h = row(n-1, 2*y)
    e, f, g = row(n-1, (2*y-1)//3) if y % 3 == 2 else (0, 0, 0)
    return c+e, d+f+e-c, h+g+2*(f-d)


def check_rows():
    count = 0
    for n in range(1, 12):
        sums = [[Fraction() for _ in range(3)] for _ in range(29)]
        for x in range(1, 28*2**n+1):
            z, b = x, 0
            for _ in range(n):
                b += 2*(z % 2)-1
                z = T(z)
            if 3 <= z <= 28:
                for i, w in enumerate((1, b, b*b-n)):
                    sums[z][i] += Fraction(w, x)
        for y in range(3, 29):
            assert row(n, y) == tuple(sums[y])
            count += 1
    return count


def check_paths():
    records, deficits = 0, 0
    for x in range(3, 10001):
        z, q, a, minimum = x, 0, 1, 0
        visited = {}
        for n in range(1, 121):
            if z <= 2:
                break
            if z in visited:
                j, k = visited[z]
                assert 8*(2*(q-k)-(n-1-j)) > n-1-j
                break
            visited[z] = n-1, q
            q += z % 2
            z = T(z)
            b = 2*q-n
            intercept_num = (z << n)-3**q*x
            if b < minimum:
                minimum = b
                assert intercept_num <= 2**n
                if z >= 3:
                    assert x*3**q >= 2**(n+1)
                deficits += 1
            if 2**n >= a*3**q:
                a = Fraction(2**n, 3**q)
                assert 0 <= 2*intercept_num <= n*2**n
                records += 1
    return records, deficits


if __name__ == "__main__":
    print(check_rows(), "rows, record and deficit checks", check_paths())
