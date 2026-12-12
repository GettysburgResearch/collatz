"""Exact small-depth checks of CROSS (5) through two separate counts."""
from collections import Counter
from fractions import Fraction
from functools import cache


@cache
def count(n):
    ans = []
    for x in range(1 << n):
        d = 0
        for _ in range(n):
            if x % 2:
                d += 1
                x = (3*x+1)//2
            else:
                x //= 2
        ans.append(d)
    return ans


def rectangles(n, a, q, shifts):
    # Directly project each affine rectangle to the quotient.
    two, tri = 1 << n, 3**n
    words = []
    for mask in range(two):
        d, num = 0, 0
        for t in range(n):
            if mask >> t & 1:
                num = 3*num + 2**t
                d += 1
        words.append((3**d, num))

    @cache
    def density(real, trit):
        # Input real = (real+epsilon)/(q*two), trit = trit/q.
        # Determine any integer lift placing the real coordinate
        # in the image interval and match the shifted trit class.
        ans = 0
        for scale, num in words:
            low = (real-q*num) // (q*two)
            for lift in range(low-(scale//two)-1, low+1):
                if (0 <= real-q*(num+lift*two) < q*scale and
                        (two*trit-q*(num+lift*two)) % scale == 0):
                    ans += 1
        return ans

    total = 0
    for i in range(a*q*two):
        for j in range(tri):
            m = density(i//a, (q*j) % tri)
            if not m:
                continue
            for p in shifts:
                total += m*density(i+two*p, (a*q*j+p) % tri)
    return Fraction(total, a*q*two*tri*len(shifts))


def pairs(n, a, q, shifts):
    # Same correlation by sampling a shared binary tape at all levels.
    two = 1 << n
    odds = count(n)
    total = Fraction(0)
    for v in range(-n, n+1):
        num, den = a*3**max(v, 0), 3**max(-v, 0)
        mult = num*pow(den, -1, two)
        offset = Counter()
        for j in range(den):
            for i in range(q*num):
                for p in shifts:
                    f = (i + q*j + den*p)//(q*den)
                    d = q*j + den*p - den*q*f
                    offset[(d*pow(den*q, -1, two)) % two] += 1
        hits = sum(w for b, w in offset.items() for x in range(two)
                   if v+odds[(mult*x+b) % two]-odds[x] == 0)
        total += Fraction(hits, two*sum(offset.values()))
    return total


if __name__ == "__main__":
    checks = 0
    for q, shifts in [(1, [0]), (5, list(range(1, 5))),
                      (7, list(range(7))), (23, sorted({pow(2, j, 23) for j in range(11)}))]:
        assert {3*p % q for p in shifts} == {2*p % q for p in shifts} == set(shifts)
        for a in [1, 5, 7]:
            for n in range(5):
                x = rectangles(n, a, q, shifts)
                y = pairs(n, a, q, shifts)
                assert x == y, (q, a, n, x, y)
                checks += 1
    print(checks, "projected rectangle and binary-pair correlations agree")
