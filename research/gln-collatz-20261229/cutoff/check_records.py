"""Check r, marked short cuts and record interval charges exactly."""
from fractions import Fraction
from itertools import accumulate
from check_halving import paths


def check(maximum=15):
    total = 0
    for s in range(1, maximum+1):
        for g in paths(s):
            t = [0, *accumulate(g)]
            n = len(g)
            m = 3**n
            b = sum(3**i << (s-j) for i, j in enumerate(t[1:]))
            x = -b*pow(m, -1, 1 << s) % (1 << s)
            drops = [Fraction(1 << t[i], 3**i) for i in range(1, n+1)]
            r = max(1, min([2, *drops]))  # exponential of the log record
            d = min(range(n+1), key=lambda i: 4*t[i]-7*i-4*(i > 0))
            assert max(1, min([2, *drops[:d]])) == r
            y, q, minimum = x, 0, Fraction(x)
            for i in range(1, s+1):
                q += y % 2
                y = (3*y+1 if y % 2 else y)//2
                u = Fraction(x*3**q, 1 << i)
                if i < s:
                    minimum = min(minimum, u)
            assert q == n and r == max(1, minimum/u)
            if r > 1 and u < Fraction(4, 3) and minimum > 1:
                assert y == 1 and r == 2
                total += 1
    for x in range(-1200, 1201):
        if x == 0:
            continue
        y, u, minimum = x, Fraction(1), Fraction(1)
        intervals = []
        for _ in range(96):
            u *= Fraction(3 if y % 2 else 1, 2)
            y = (3*y+1 if y % 2 else y)//2
            if u < minimum:
                intervals.append((u, minimum))
                minimum = u
        for threshold in (1, 2, 16, 64):
            q = Fraction(threshold, abs(x))
            amount = sum(b-a for a, b in intervals if a <= q)
            assert amount <= min(1, 2*q)
    print("threshold witnesses", total, "signed charge checks", 2400*4)


if __name__ == "__main__":
    check()
