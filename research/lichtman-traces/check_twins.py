"""Verify the exact rectangular variance for prime indicators over small fields.

These sizes check the finite identity. They do not satisfy the hypotheses
of the analytic prime-pair estimate.
"""
from collections import Counter
from itertools import product


def monic(n, p):
    return [a+(1,) for a in product(range(p), repeat=n)]


def divides(f, g, p):
    a = list(f)
    for i in range(len(a)-len(g), -1, -1):
        v = a[i+len(g)-1]
        for j,c in enumerate(g):
            a[i+j] = (a[i+j]-v*c) % p
    return not any(a)


def test(p, n, counts):
    small = [g for j in range(1, n//2+1) for g in monic(j, p)]
    primes = [f[:-1] for f in monic(n, p) if all(not divides(f,g,p) for g in small)]
    if n in (2,3,5):
        assert len(primes)*n == p**n-p
    if n == 4:
        assert len(primes)*n == p**n-p**2
    pairs = [(a, tuple((y-x) % p for x,y in zip(a,b))) for a,b in product(primes,repeat=2)]
    r = Counter(h for _,h in pairs)
    whole = sum(v*v for v in r.values())
    for m in range(1,n):
        rows = Counter((a[m:],h) for a,h in pairs)
        short = sum(v*v for h,v in r.items() if not any(h[m:]))
        fourth = sum(v*v for v in rows.values())
        assert fourth == short
        H = p**(n-m)
        centered = sum((H*rows[A,h]-v)**2 for A in product(range(p),repeat=n-m)
                       for h,v in r.items())
        assert centered == H**2*short-H*whole
        counts['centered fourth moments'] += 1
        counts['pair incidences with row'] += len(pairs)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('run without -O')
    checks = Counter()
    for p, high in [(2,7),(3,5),(5,4),(7,3)]:
        for n in range(2, high+1):
            test(p,n,checks)
    print(dict(checks))
