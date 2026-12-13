"""Finite checks of the wrap table and four-column operator identities."""
from collections import Counter, defaultdict
from itertools import product
from math import gcd


def wrap_table():
    signs = (1, -1, -1, 1)
    sizes = []
    for wrap in [(0,0,0,0), (0,0,0,1), (0,1,0,1), (0,1,1,1)]:
        row = defaultdict(set)
        for bits in product((0,1), repeat=4):
            grades = [a+b for a,b in zip(wrap,bits)]
            g = sum(s*u for s,u in zip(signs, grades))
            f = sum(s*(1 << u) for s,u in zip(signs, grades))
            row[g].add(f)
        sizes.append(max(map(len, row.values())))
    assert sizes == [1,2,3,2]
    assert 3**2 > 2**3
    print("Wrap sizes", sizes)


def operators():
    zero = (0,0,0)
    a,b,c = (1,0,0),(0,1,0),(0,0,1)

    def plus(x, y):
        return tuple(i+j for i,j in zip(x,y))

    def minus(x):
        return tuple(-i for i in x)

    def mult(p, q):
        out = Counter()
        for x,s in p.items():
            for y,t in q.items():
                out[plus(x,y)] += s*t
        return out

    def shift_add(p, x, q, sign=1):
        out = Counter(p)
        for y,s in q.items():
            out[plus(x,y)] += sign*s
        return out

    def delta(x):
        return Counter({zero: 1, x: -1})

    p = Counter({zero:1, a:1, b:-1, c:-1})
    adjoint = Counter({minus(x):s for x,s in p.items()})
    for u,v in ((b,c),(c,b)):
        y = plus(a,v)
        assert shift_add(p,y,adjoint) == mult(delta(u),delta(plus(y,minus(u))))
    y = plus(b,c)
    assert mult(delta(a),shift_add(p,y,adjoint,-1)) == mult(
        delta(plus(a,a)),delta(plus(y,minus(a))))
    print("All three identities checked as Laurent polynomials")


def orders():
    for p in range(2,81):
        for h in range(1,p):
            if p//gcd(p,h) >= 4:
                assert any(0 < (h*m)%p <= p//4 for m in (-3,-2,-1,1,2,3))
        short = [x for x in range(p) if p//gcd(x,p) <= 3]
        for x,y in product(short,repeat=2):
            assert (6*(x+y))%p == 0
    print("Short multiples and order implications checked through period 80")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    wrap_table()
    operators()
    orders()
