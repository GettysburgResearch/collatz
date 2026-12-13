"""Exact finite tests for SHIFTED_WORDS.md. No optional dependencies."""
from collections import Counter
from math import comb

def check(condition, data):
    if not condition:
        raise AssertionError(data)

def marks(t):
    layer = [(0, 0)]
    for i in range(t):
        layer += [(d+1, 3*m+2**i) for d, m in layer]
    return layer

def shortcut(x):
    return (3*x+1)//2 if x%2 else x//2

def shortcut_grade(x, t):
    q = [0]
    for _ in range(t):
        q.append(q[-1]+x%2)
        x = shortcut(x)
    return q

def witnesses(a, t, d, m, width=3):
    # m is the unscaled affine intercept. The upper endpoint is open.
    s, b = 2**t, 3**d
    first = (b*a+m+s-1)//s
    stop = (width*(b*a+m)+b+width*s-1)//(width*s)
    for y in range(first, stop):
        r = s*y-b*a-m
        z = (m*pow(s,-1,b)-y)%b
        check(0 <= width*r < b, ("window",a,t,d,m,y,r))
        check((-s*z)%b == r, ("residue",a,t,d,m,y,r,z))
        yield y,r,z

def test_all(T=13):
    total = links = copied = 0
    for a in [1, 3, 7, 27, 63, 4095]:
        prev = {}
        counts = shortcut_grade(a,T)
        for t in range(1,T+1):
            entries = {}
            for d,m in marks(t):
                if 3**d < 2**t:
                    continue
                for y,r,z in witnesses(a,t,d,m):
                    key = (d,z)
                    check(key not in entries, ("pair",a,t,d,m,y,z))
                    entries[key] = (r,y)
                    total += 1
                    for k in range(t+1):
                        if r % 2**k:
                            break
                        check(counts[k] <= d <= counts[k]+t-k,
                              ("anchor",a,t,k,d,m,r,y))
                        copied += 1
                    for c in (d-1,d):
                        p = prev.get((c,z%3**c))
                        if p is not None:
                            check(r == 2*p[0], ("carry",t,d,z,p,r))
                            links += 1
            check(((counts[t],0) in entries) == (3**counts[t] >= 2**t),
                  ("zero shift",a,t,counts[t]))
            prev = entries
    return total,links,copied

def test_nested():
    # A genuine constrained block alphabet, plus the extreme single-word case.
    tests = 0
    for n,k,j in [(4,3,5),(3,2,6),(1,1,15)]:
        B,D = 3**k,2**n
        alpha = [m for q,m in marks(n) if q==k]
        check(len(alpha)==comb(n,k),("alphabet",n,k))
        layer = [0]
        for i in range(j):
            layer = [B*m+D**i*c for m in layer for c in alpha]
        Z = [z for m in layer for _,_,z in witnesses(2,n*j,k*j,m)]
        check(len(set(Z))==len(Z),("distinct",n,k,j))
        for q in range(k*j+1):
            # Exact integer interval count in each parent cylinder.
            v = 3**q
            boxes = Counter(z % v for z in Z)
            floor = B**j//(3*D**j*v)
            ceil = (B**j+3*D**j*v-1)//(3*D**j*v)
            if floor:
                check(len(boxes)==v,("missing",n,k,j,q))
            for z,c in boxes.items():
                check(floor*len(layer) <= c <= ceil*len(layer),
                      ("count",n,k,j,q,z,c))
                tests += 1
    return tests

def test_rational(T=80):
    # This part uses the necessary small-residue test without testing the word.
    total = 0
    for m in range(-24,25):
        for n in range(1,35):
            if n%3 == 0:
                continue
            for s,h in [(2,3),(3,4),(7,8),(1,1)]:
                previous = None
                for t in range(1,T+1):
                    d = (t*s+h-1)//h
                    q = 3**d
                    r = (-2**t*m*pow(n,-1,q))%q
                    if 3*r>=q:
                        previous = None
                        continue
                    value = (n*r+2**t*m)//q
                    check(3*abs(value) <= n+3*abs(m),("size",m,n,t,r))
                    if previous is not None:
                        dp,c = previous
                        check(3**(d-dp)*value==2*c,("rational",m,n,t,c,value))
                        total += 1
                    previous = d,value
    return total

if __name__ == "__main__":
    total,links,copied=test_all()
    print(f"{total} witnesses, {links} adjacent hits, {copied} anchor checks")
    print(f"{test_nested()} block cylinder counts, {test_rational()} rational links")
