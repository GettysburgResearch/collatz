"""Check the calendar, record and copy identities behind MOVING and TAGS.

All real inputs use rational X=2^(m+v). Instead of z we store 2^z.
No limiting claims or external inputs are tested.
"""
from fractions import Fraction as F
from functools import lru_cache
from collections import defaultdict, Counter


@lru_cache(None)
def hit(x, h):
    q = l = 0
    while x >= (1 << h):
        if x % 2:
            x = 3*x + 1
            q += 1
        x >>= 1
        l += 1
        assert l < 5000
    return x, l, q


def scale(t, q):
    return F(3)**q / F(2)**t


def mark(x, h):
    y, l, q = hit(x, h)
    return y, scale(l, q)*x/y


def rotated(X, m, k):
    a = X*F(3)**k
    j = 0
    while a >= 2 << m:
        a /= 2
        j += 1
    while a < 1 << m:
        a *= 2
        j -= 1
    return a, j


def labels(X, m, h, d):
    # Every integer contributing a translated interval at the chosen image.
    x = int(X)+d
    y, l, q = hit(x, h)
    Z = scale(l,q)*X/y
    got = set()
    for k in range(-6, 7):
        A, j = rotated(X,m,k)
        z, t, g = hit(int(A)+d,h)
        slot = (z,scale(t,g)*A/z)
        assert (slot == (y,Z)) == ((z,j+t,k+g) == (y,l,q))
        if slot == (y,Z):
            got.add(k)
    assert 0 in got
    return got


def calendar(X, m, d, deadline, radius):
    # Accumulate pairwise agreement as an equivalence relation, not a count.
    groups = defaultdict(list)
    for k in range(-radius,radius+1):
        A,j = rotated(X,m,k)
        v = int(A)+d
        q = k
        for _ in range(j,deadline):
            if v % 2:
                v = 3*v + 1
                q += 1
            v //= 2
        groups[(v,q)].append(k)
    return {tuple(indices) for indices in groups.values()}


def period_test():
    m = 22
    deadline = 9
    radius = 2
    P = 3**radius * (1 << deadline)
    checked = multi = 0
    for i in range(1000):
        X = F((1 << m)*(1000+i),1000)
        if X+P >= 2 << m:
            continue
        if any(rotated(X,m,k)[1] != rotated(X+P,m,k)[1]
               for k in range(-radius,radius+1)):
            continue
        for d in (-7,0,2):
            g = calendar(X,m,d,deadline,radius)
            assert g == calendar(X+P,m,d,deadline,radius)
            checked += 1
            multi += any(len(c)>1 for c in g)
    assert multi
    print("Periodic families checked", checked, "with a nontrivial class", multi)


def main():
    sizes = Counter()
    for m in (7,10,13):
        for x in range(1 << m, 2 << m, 31):
            X = F(x)+F(5,13)
            for d in (-3,0,1):
                a = labels(X,m,4,d)
                b = labels(X,m,6,d)
                assert b <= a
                sizes[len(a),len(b)] += 1
    assert any(i>j for i,j in sizes)
    print("Nested calendar checks", sum(sizes.values()))
    for h in range(2,7):
        for b in range(h+1,10):
            tagged = {}
            for x in range(1 << b, 4097):
                y, w = mark(x,b)
                u, v = mark(y,h)
                assert mark(x,h) == (u,w*v)
                assert tagged.setdefault(y, (u,v)) == (u,v)
            assert len(tagged) == 1 << (b-1)
    print("All downward folds agree for the tested sources through 4096")
    period_test()


if __name__ == "__main__":
    main()
