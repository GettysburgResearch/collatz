"""Two-variable recurrence, killed-walk sources and off-centre ray."""
from fractions import Fraction as F
from math import ceil
from collections import Counter


def T(x):
    return x//2 if x % 2 == 0 else (3*x+1)//2


def paths(x, t):
    j = 0
    for _ in range(t):
        j += x % 2
        x = T(x)
    return x, j


def table(t, j, D):
    R = F(2**t, 3**j)
    a, b = D
    xs = range(ceil(R*a), ceil(R*b))
    # Use a nonconstant terminal weight to catch dropped endpoints.
    return sum((y % 7)+1 for y, k in (paths(x, t) for x in xs) if k == j)/(R*7)


def strip(t):
    return range((2*t+4)//5, 3*t//5+1)


def verify_table():
    sites = active = 0
    for D in ((F(1, 4), F(5, 2)), (F(21, 10), F(23, 10)), (F(8), F(9))):
        a = {}
        def entry(t, j):
            if (t, j) not in a:
                a[t, j] = table(t, j, D)
            return a[t, j]

        for t in range(10, 28):
            for j in strip(t):
                R = F(2**t, 3**j)
                def score(v):
                    y, q = paths(v, t-1)
                    return (y % 7)+1 if q == j-1 else 0
                A, B = (ceil((3*R*c+1)/2) for c in D)
                odd_sum = sum(score(v) for v in range(A, B) if v % 3 == 2)
                e = odd_sum/(7*R) - entry(t-1, j-1)/2
                inside = outside = 0
                for r in (j-1, j):
                    if r in strip(t-1):
                        inside += entry(t-1, r)/2
                    else:
                        outside += entry(t-1, r)/2
                assert entry(t, j) == inside+outside+e
                sites += 1
                active += bool(entry(t, j))
    assert active > 30
    return sites, active


def verify_kernel():
    end = 63
    last = {}
    sources = {}
    for t in range(20, end+1):
        a = {j: F((j*t+7*j+13) % 37, 37) for j in range(t+1)}
        for j in strip(t):
            if t == 20:
                s, e = a[j], 0
            else:
                s = sum((last[r]/2 for r in (j-1, j) if r not in strip(t-1)), F(0))
                e = a[j]-(last[j]+last[j-1])/2
            sources[t, j] = (s, e)
        last = a
    for final in strip(end):
        G = {final: F(1)}
        total = F(0)
        for t in range(end, 19, -1):
            total += sum(sum(sources[t, j])*G.get(j, F(0)) for j in strip(t))
            G = {r: (G.get(r, F(0))+G.get(r+1, F(0)))/2 for r in strip(t-1)}
        assert total == last[final]
    return len(sources)


def verify_ray():
    assigned = Counter()
    for u in range(20, 2000):
        r = 3*u//5+1
        incoming = r in strip(u+1)
        if u % 5 == 1:
            assert incoming and r == 3*(u//5)+1
        if incoming:
            m = (u+9)//5
            assert 0 <= 3*m-r <= 5*m-u <= 9
            assert 5*m >= u+5
            assigned[m] += 1
    assert max(assigned.values()) <= 5
    return sum(assigned.values())


if __name__ == "__main__":
    print("Sites and nonzero sites", verify_table())
    print("Kernel source sites", verify_kernel())
    print("Upper contributions", verify_ray())
