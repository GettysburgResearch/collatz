"""Generate and check the exact prime bands, integrals and logarithm clock."""

from fractions import Fraction as F
from itertools import pairwise
from math import floor, isqrt, prod
from pathlib import Path
import subprocess
import sys
import tempfile


def require(ok, message):
    if not ok:
        raise ArithmeticError(message)


def selected_bands():
    knots = {F(j) for j in range(28)}
    for weight, offset in ((13, F(-1, 2)), (14, 0)):
        for j in range(-2, 17):
            t = 27 * (j-offset) / F(weight)
            if 0 < t < 27:
                knots.add(t)
    def remainder(s):
        frac = lambda x: x-floor(x)
        return frac(13*s/27-F(1, 2)) + 2*frac(14*s/27) - frac(s)
    seeds = []
    for left, right in pairwise(sorted(knots)):
        mid = (left+right)/2
        zero = mid-remainder(mid)*F(27, 14)
        if min(right, zero) > left:
            seeds.append((left, min(right, zero)))
    candidates = []
    for j in range(70):
        for a, b in seeds:
            v, w = max(F(27, 28), a+27*j), b+27*j
            if v < w:
                candidates.append((1/w, 1/v))
    selected = sorted(candidates, key=lambda pair: pair[0]-pair[1])[:180]
    require(all(remainder((1/a+1/b)/2) < 0 for a, b in selected), "negative prime bands")
    require(all(b <= c for (_, b), (c, _) in pairwise(sorted(selected))), "disjoint prime bands")
    return selected


def root_upper(number):
    scale = 2**48
    return F(isqrt(floor(number*scale**2))+1, scale)


def prime_tail(bands):
    first = 2**36
    require(min(a for a, b in bands)*first-1 > 2**26, "lower prime-counting endpoints")
    eps = F(1, 50000000)
    degree = F(28, 27) + F(4, first)
    tail = (1+eps)*degree + F(94, 100)*root_upper(degree/first)
    for a, b in bands:
        tail -= b-a
        # At an excluded upper endpoint use theta(b*N)-log(2N).
        tail += eps*(a+b) + F(237, 100)*root_upper(b/first) + F(37, first)
    tail += F(2*38, first)
    require(tail < F(9812, 10000), "analytic prime-cost tail")
    require(F(2*1400, 2**44) + F(2, 3**43*43)*(1-F(1, 9))**-1 < F(1, 2**30),
            "logarithm table truncation")
    print("analytic prime cost below", float(tail))


def integral_extrema():
    nodes, weights = (0, 25, 49), (13, 14, 14)
    def derivative(t):
        return sum(F(w*(1225-u), t-u) for w, u in zip(weights, nodes)) + 27-sum(weights)
    for a, b in pairwise(nodes):
        left, right = F(a), F(b)
        for _ in range(23):
            mid = (left+right)/2
            if derivative(mid) > 0:
                left = mid
            else:
                right = mid
        top = prod(max(abs(left-u), abs(right-u))**w for u, w in zip(nodes, weights))
        ratio = top/(1225-right)**27
        require((ratio.numerator**2000 << (27*7761)) < ratio.denominator**2000,
                "physical integral decay 3.8805 bits per pole index")
    radius = F(12243, 500)
    t = (35+radius)**2
    value = prod((t-u)**w for u, w in zip(nodes, weights))/(radius*(70+radius))**27
    require(value.numerator**4000 < (value.denominator**4000 << (27*26841)),
            "residue growth 6.71025 bits per pole index")
    require(radius**2 < 70*28 and (35+radius)**4 < 2**24 and 5*49**2 < 2**14,
            "archimedean factors")


def determinant():
    ln2 = sum(2*F(1, 3)**(2*j+1)/(2*j+1) for j in range(9))
    clear = F(10, 27)+F(9812, 10000)/ln2
    small, big = F(7761, 2000)-clear, F(26841, 4000)+clear
    require(big/small < F(40564, 10000), "linear-form exponent")
    require(F(33554432, 1)/(F(7761, 2000)-F(10, 27)-F(9812, 10000)/F(694, 1000))
            > 16000000, "first index covered by the sieve")
    require(32 + 26*big/small + 27*big + big/small < 400, "cycle constant")
    slope = F(2556, 1000)*F(585028, 10**6)/F(1584, 1000)
    gap = 1-slope*F(10564, 10000)
    cost = 56+1+4*14422+F(2556, 1000)*(2+2*F(585028, 10**6))+slope*409
    require(gap*33554432 > cost, "general fifth-difference code")
    print("linear-form exponent below 4.0564, coding margin above",
          int(gap*33554432-cost), "bits")


def main():
    bands = selected_bands()
    prime_tail(bands)
    integral_extrema()
    determinant()
    if "--sieve" in sys.argv:
        source = Path(__file__).with_name("check_profile_prime_cost.cpp")
        lines = [str(len(bands))] + [f"{a.numerator} {a.denominator} {b.numerator} {b.denominator}"
                                   for a, b in bands]
        with tempfile.TemporaryDirectory() as tmp:
            exe = Path(tmp)/"prime-cost"
            subprocess.run(["c++", "-std=c++17", "-O3", str(source), "-o", str(exe)], check=True)
            subprocess.run([str(exe)], input="\n".join(lines)+"\n", text=True, check=True)


if __name__ == "__main__":
    main()
