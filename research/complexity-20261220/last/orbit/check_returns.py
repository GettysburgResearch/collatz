"""Exact endpoint check for the first-return partition in RETURNS."""
from fractions import Fraction as F


def denominator(a):
    p0, p1, q0, q1 = 0, 1, 1, 0
    while a:
        b = int(a)
        p0, p1, q0, q1 = p1, b*p1+p0, q1, b*q1+q0
        yield p1, q1
        a -= b
        if a:
            a = 1/a


def check(a):
    previous = None
    cases = 0
    for h, q in denominator(a):
        if q > 400:
            break
        if previous is not None and previous[1] > 2 and q*a != h:
            b = a if q*a > h else -a
            j, p = previous
            d, e = abs(p*a-j), abs(q*a-h)
            assert (p*b) % 1 == 1-d and (q*b) % 1 == e
            for u in [F(0), (d-e)/2, d-e, d-e/2]:
                t = next(i for i in range(1, q+p+1) if (u+i*b) % 1 < d)
                assert t == (q if u+e < d else q+p)
                cases += 1
        previous = (h, q)
    return cases


if __name__ == "__main__":
    print("Return endpoints and interiors",
          sum(check(F(j, 997)) for j in range(1, 997, 13)))

