"""Construct scattered rank profiles, reconstruct actual cycles, and verify complete denominators."""
from math import gcd, isqrt, prod
from itertools import product

def box_word(p, origin, sides):
    s = (3**p).bit_length()
    mask = {origin + sum(h*j for (h,_),j in zip(sides, ix))
            for ix in product(*(range(n) for _,n in sides))}
    assert max(mask) < s-p
    assert len(mask) == prod(n for _,n in sides)
    grade = [int(p-1-i*s%p in mask) for i in range(p+1)]
    prefix = [i*s//p+g for i,g in enumerate(grade)]
    gaps = [b-a for a,b in zip(prefix,prefix[1:])]
    assert all(a>=1 for a in gaps) and sum(gaps)==s
    D=(1<<s)-3**p
    carry=0
    for i in range(p):
        carry=3*carry+(1<<prefix[i])
    denominator=D//gcd(D,carry)
    # Apply each filter in Z[X]/(X^p-2).
    packet=[1+(r in mask) for r in range(p)]
    for h in [1]+[h for h,n in sides]:
        packet=[(2 if r<h else 1)*packet[(r-h)%p]-packet[r] for r in range(p)]
    support=[r for r,x in enumerate(packet) if x]
    assert all(x%3 for x in packet if x)
    mass=sum(map(abs,packet))
    assert (1<<s)*2*mass*denominator >= D*3**((p+len(support)-1)//len(support))
    # Compare the direct numerator of every rank and the unfiltered source if requested.
    min_errors=None
    if p<=1009:
        from collections import Counter
        for lag in range(1,p):
            clocks=[prefix[(i+lag)%p]+(s if i+lag>=p else 0)-prefix[i] for i in range(p)]
            misses=p-Counter(clocks).most_common(1)[0][1]
            min_errors=misses if min_errors is None else min(min_errors,misses)
    return s,len(mask),len(support),denominator.bit_length(),min_errors

def main():
    for p in (503,1009,2003,4001,8011,16001):
        assert all(p%d for d in range(2,isqrt(p)+1))
        h=isqrt(p)
        out=box_word(p,p//8,[(h,p//(4*h))])
        assert out[2]==6
        print(p,*out)
    # Two independent offset directions, with 12 distinct signed corners
    # including those from the background second differences.
    for p in (1009,2003):
        print('rectangle',p,box_word(p,p//8,[(7,4),(43,3)]))

if __name__=='__main__':
    main()
