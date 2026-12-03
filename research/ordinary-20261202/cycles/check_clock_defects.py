"""Exact two-prime lower bounds for primitive odd rational cycles."""
from fractions import Fraction
from itertools import product
from math import gcd
from functools import reduce

def valuation(n, prime):
    if n == 0:
        return float('inf')
    n = abs(n)
    e = 0
    while n % prime == 0:
        n //= prime
        e += 1
    return e

def packet(steps, lag, nominal):
    p = len(steps)
    assert 0 < lag < p
    s = sum(steps)
    det = (1 << s) - 3**p
    assert det > 0
    clock = [0]
    for value in steps * 2:
        clock.append(clock[-1] + value)
    base = [clock[i] - i*s//p for i in range(p)]
    other = [clock[i + lag] - nominal - i*s//p for i in range(p)]
    low = min(min(base), min(other))
    first = [1 << (n-low) for n in base]
    second = [1 << (n-low) for n in other]
    coeff = [b-a for a,b in zip(first,second)]
    assert any(coeff)
    scale = reduce(gcd, coeff)
    while (common := gcd(scale, det)) > 1:
        scale //= common
    coeff = [z//scale for z in coeff]
    assert scale > 0
    mass = sum(map(abs, coeff))
    factor = Fraction(3*det, 2*(1<<s)*mass)
    best = 0
    for i in range(p):
        dyadic = min(((i+j)*s//p - i*s//p) + valuation(coeff[(i+j)%p],2) for j in range(p))
        ternary = min(j + valuation(coeff[(i-1-j)%p],3) for j in range(p))
        best = max(best, (1 << dyadic)*3**ternary)
    return factor*best, coeff

def actual_denominator(steps):
    s = 0
    num = 0
    for a in steps:
        num = 3*num + (1 << s)
        s += a
    det = (1 << s) - 3**len(steps)
    return det // gcd(det,num)

def main():
    cases = 0
    exclusions = 0
    multisheet = 0
    no_zeros = None
    for p in range(2,7):
        for steps in product(range(1,4),repeat=p):
            if min(steps[i:]+steps[:i] for i in range(p)) != steps:
                continue
            if any(steps[i:]+steps[:i] == steps for i in range(1,p)):
                continue
            s = sum(steps)
            if (1<<s) <= 3**p:
                continue
            den = actual_denominator(steps)
            for h in range(1,p):
                for b in range(h*s//p-1, h*s//p+3):
                    lower, coeff = packet(steps,h,b)
                    assert lower <= den, (steps,h,b,lower,den)
                    cases += 1
                    if lower > 1:
                        exclusions += 1
                        multisheet += gcd(p,s)>1
                        if 0 not in coeff and (no_zeros is None or no_zeros[0]<lower):
                            no_zeros = lower,steps,h,b,coeff,den
    print('finite rankings, strict exclusions, strict noncoprime exclusions:',cases,exclusions,multisheet)
    print('strict nonzero-coefficient fixture:', no_zeros)

if __name__ == '__main__':
    main()
