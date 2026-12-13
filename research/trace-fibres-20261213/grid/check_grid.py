"""Exact finite tests of the two grid inequalities. Python 3, no packages."""
from math import gcd
from collections import Counter

def advance(a, d, t):
    k = 0
    for _ in range(t):
        b = a % 2
        a = (3*a + d if b else a) // 2
        k += b
    return a, k

def grid(d, b, a, t):
    # x_i=(a+bi)/d. The offset is an integer, even on a non-unit grid.
    u = (2*a*pow(b, -1, d)) % d
    image = [advance(a + b*i, d, t) for i in range(d)]
    offsets, bad = set(), 0
    for i, (y, q) in enumerate(image):
        j = (3*i+u) % d
        z, r = image[j]
        numerator = a+b*j-3*(a+b*i)
        assert numerator % d == 0
        offsets.add(numerator//d)
        bad += (y != z or q != r+1)
        assert (pow(2,t,d)*y-pow(3,q,d)*(a+b*i)) % d == 0
    assert len(offsets) <= 4
    assert len(set(image)) == d
    count = len({y for y, _ in image})
    assert count <= bad
    lo = Counter(q for _,q in image)
    assert max(lo.values()) <= count
    return count, bad

if __name__ == '__main__':
    checks = 0
    for d in range(1,170,2):
        if gcd(d,6) > 1:
            continue
        for b in (1,3,9,27):
            for a in (0,1,d+2,2*b*d+1):
                for t in (0,1,2,5,10,20,50):
                    grid(d,b,a,t)
                    checks += 1
    print('grids', checks)
    for d in (1009, 10007, 100003):
        t = d.bit_length()-1
        print('d,t,images,faults',d,t,*grid(d,1,0,t))
