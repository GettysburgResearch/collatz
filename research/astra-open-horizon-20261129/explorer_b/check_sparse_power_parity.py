"""Exact rational anchor agreement and moving sparse-power residual checks."""
from math import gcd


def next_numerator(x, denominator):
    return (3*x + denominator)//2 if x % 2 else x//2


def valuation(value):
    value = abs(value)
    assert value > 0
    return (value & -value).bit_length() - 1


def main():
    anchors = [(p, d) for p in range(-7, 8) for d in (1, 3, 5) if gcd(p, d) == 1]
    residuals = comparisons = ascents = 0
    for g in (3, 5, 9):
        for k in (4, 11, 37):
            for a, b in ((1, -1), (-3, 4), (5, -7)):
                n = a*g**k+b
                x, q, intercept = n, 0, 0
                for t in range(18):
                    assert 2**t*x == 3**q*n + intercept
                    assert 0 <= intercept <= 3**t-2**t
                    for p, d in anchors:
                        cleared = (d*3**q*a)*g**k + d*(3**q*b+intercept) - 2**t*p
                        assert cleared == 2**t*(d*x-p)
                        residuals += 1
                        if cleared == 0:
                            continue
                        expected = valuation(cleared)-t
                        x0, p0 = x, p
                        for j in range(expected):
                            assert x0 % 2 == p0 % 2
                            x0 = next_numerator(x0, 1)
                            p0 = next_numerator(p0, d)
                        assert x0 % 2 != p0 % 2
                        comparisons += 1
                    if x % 2:
                        intercept = 3*intercept+2**t
                        q += 1
                    x = next_numerator(x, 1)
    for k in range(1, 90):
        for u in (-9, -1, 1, 4, 23):
            x = 2**k*u-1
            for _ in range(k):
                assert x % 2
                x = next_numerator(x, 1)
            assert x == 3**k*u-1
            ascents += 1
    print(f"{residuals} exact moving residuals; {comparisons} full common prefixes; "
          f"{ascents} forced-rise endpoints")


if __name__ == "__main__":
    main()
