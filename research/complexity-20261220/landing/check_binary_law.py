"""Exact Walsh identities for one ordinary fixed-target mark and misses."""
import argparse
from fractions import Fraction
from math import log2, sqrt


def labels(n, steps):
    """Hit 5 by the given date, and avoid 1 through that same date."""
    half = 1 << n
    hit5 = []
    miss1 = []
    for x in range(half, 2 * half):
        seen = x == 5
        for _ in range(steps):
            if x == 1:
                break
            x = (3*x+1)//2 if x & 1 else x//2
            seen |= x == 5
        hit5.append(int(seen))
        miss1.append(int(x != 1))
    return hit5, miss1


def transform(f):
    a = list(f)
    s = 1
    while s < len(a):
        for k in range(0, len(a), 2*s):
            for i in range(k, k+s):
                a[i], a[i+s] = a[i]+a[i+s], a[i]-a[i+s]
        s *= 2
    return a


def check(n, name, f):
    m = 1 << n
    t = sum(f)
    a = transform(f)
    w = [x*x for x in a]
    assert w[0] == t*t and sum(w) == m*t
    w[0] = 0
    centered = t*(m-t)
    assert sum(w) == centered
    if n <= 12:
        # Covariance after toggling a mask, normalized by m^2.
        flipped = transform(w)
        for mask in range(m):
            if mask.bit_count() <= 2:
                assert flipped[mask] == m*sum(
                    v*f[x ^ mask] for x, v in enumerate(f)) - t*t
        for r in (1, 2, 3):
            # All r-tuples, including repeated digit locations.
            probs = {0: 1}
            for _ in range(r):
                new = {}
                for mask, count in probs.items():
                    for i in range(n):
                        mm = mask ^ (1 << i)
                        new[mm] = new.get(mm, 0) + count
                probs = new
            left = sum(count*flipped[k] for k, count in probs.items())
            right = sum((n-2*j.bit_count())**r * v for j, v in enumerate(w))
            assert left == right
    if centered:
        d = Fraction(sum(j.bit_count()*v for j, v in enumerate(w)), n*centered)
        k = max(1, n//4)
        high = Fraction(sum((j >> (n-k)).bit_count()*v for j, v in enumerate(w)),
                        k*centered)
        low = Fraction(sum(v for j, v in enumerate(w) if j.bit_count() <= n//4),
                       centered)
        print(f"{n:2} {name:5} {t:6}/{m:6}  {float(d):.6f}"
              f"    {float(high):.6f}        {float(low):.6f}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--depth", type=int, default=13)
    args = parser.parse_args()
    print(" n mark      ones/ total    E[D/n]   top quarter   mass at D <= n/4")
    for n in range(2, args.depth+1):
        hit5, miss1 = labels(n, 5*n)
        check(n, "hit5", hit5)
        check(n, "miss1", miss1)
    b = sqrt(log2(3)/2)
    print("Proposed E[D/n] limit at positive variance:", b/(2*(1+b)))


if __name__ == "__main__":
    main()
