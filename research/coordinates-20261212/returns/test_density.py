"""Finite language and linear-programming checks for DENSITY.md."""

from itertools import product
from math import floor, log2

G = log2(3)
g, d = G-1, 2-G


def grades(phi, n, eta):
    return tuple(range(int(phi>eta), n+1))


def paths_by_counts(phi, n, eta, length):
    count = {e:1 for e in grades(phi,n,eta)}
    for _ in range(1,length):
        b = floor(phi+G)
        phi += G-b
        count = {f:sum(v for e,v in count.items() if e<b+f)
                 for f in grades(phi,n,eta)}
    return sum(count.values())


def enumerate_paths(phi,n,eta,length):
    choices,b = [],[]
    for _ in range(length):
        choices.append(grades(phi,n,eta))
        b.append(floor(phi+G))
        phi += G-b[-1]
    return sum(all(x<z+y for x,y,z in zip(word,word[1:],b))
               for word in product(*choices))


def cost(v):
    if v<=1:
        return 0
    if v<=G:
        return v-1
    if v<=2:
        return g*(v-G+1)
    assert v<3
    a=v-2
    return (1-d*d + min(a,d)*log2(5/3) + g*max(0,min(g,a)-d)
            + log2(6/5)*max(0,a-g))


def check_cover():
    high = 0
    for i in range(10001):
        delta = i/10000
        rates=[cost(2.701-abs(delta-r)) for r in range(-2,4)]
        weights=[max(0,1-.525/v) if v else 0 for v in rates]
        assert sum(weights)<1
        high=max(high,sum(weights))
        assert all((1-w)*h<=.52500000001 for h,w in zip(rates,weights))
    print("Largest sampled sum of required projection weights", high)


def check_groups():
    # Previous group ends in grade p. Rebuild the two transition matrices.
    for count in (0,1):
        for p in (0,1,2):
            b = [2]*(1+count)+[1]
            paths = [(p,)]
            for w in b:
                allowed = (0,1,2) if w==2 else (1,2)
                paths = [t+(u,) for t in paths for u in allowed if t[-1]<u+w]
            n,x=len(paths),sum(t[-1]==2 for t in paths)
            assert (n,x)==((5-2*(p==2),3-(p==2)) if count==0
                           else (13-5*(p==2),8-3*(p==2)))
    assert max(k*(128-k) for k in range(129))==4096
    for n in (1,2):
        for eta in (.025,.22,.43,g,.688):
            for phi in (.005,.35,.48,.65,.94):
                assert paths_by_counts(phi,n,eta,7)==enumerate_paths(phi,n,eta,7)
    observed=[]
    for eta in (g,g+.004):
        v=max(log2(paths_by_counts(phi,2,eta,5000))/5000
              for phi in (.02,.17,.46,.78,.93))
        assert v<1.037+eta-g
        observed.append(v)
    print("Sampled costs for the two wider languages", *observed)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    check_cover()
    check_groups()
