"""Exact determinant, kernel and twist checks, including non-Collatz controls."""
from fractions import Fraction as F
from math import prod


def require(x):
    if not x:
        raise ArithmeticError("failed Gram identity")


def inverse_det(a):
    n = len(a)
    rows = [row[:] + [F(i==j) for j in range(n)] for i,row in enumerate(a)]
    det = F(1)
    for i in range(n):
        pivot = rows[i][i]
        require(pivot > 0)
        det *= pivot
        rows[i] = [x/pivot for x in rows[i]]
        for j in range(n):
            if i!=j and rows[j][i]:
                u = rows[j][i]
                rows[j] = [x-u*y for x,y in zip(rows[j],rows[i])]
    return det, [row[n:] for row in rows]


def obs(go, q):
    n = len(go)
    m = [[F(i==j) for j in range(n)] for i in range(n)]
    m[0][0] += n**6
    for x,y in enumerate(go,1):
        if x==1 or y>n:
            continue
        edges = ((x-1, x*x), (y-1,-q*x*y))
        for i,b in edges:
            for j,c in edges:
                m[i][j] += n**6*b*c
    det, ik = inverse_det(m)
    trace = sum(ik[i][i]/(i+1)**2 for i in range(n))
    for i in range(n):
        m[i][i] += F(1,(i+1)**2)
    top,_ = inverse_det(m)
    return trace, top/det


def predicted(go, q):
    n = len(go)
    components = {}
    for x in range(1,n+1):
        v, path = x, {}
        while v!=1 and go[v-1]<=n and v not in path:
            path[v] = len(path)
            v = go[v-1]
        if v == 1:
            continue
        if v in path:
            if q != 1:
                continue
            v = min(list(path)[path[v]:])
        components.setdefault(v,[]).append((x,q**(2*len(path))))
    r = [sum(w/x**4 for x,w in block)/sum(w/x**2 for x,w in block)
         for block in components.values()]
    return sum(r,F(0)), prod((1+x for x in r),start=F(1))


def run():
    count = 0
    for n in [3,5,8,13,21,34]:
        ordinary = [(3*x+1)//2 if x%2 else x//2 for x in range(1,n+1)]
        # A planted loop, two-cycle, chain to an exit and tree into the pin.
        controls = [ordinary, [2,1]+[3]*(n-2), [x+1 for x in range(1,n+1)]]
        if n>=8:
            controls.append([2,1,4,3,3,7,8,n+1]+[6]*(n-8))
        for go in controls:
            for q in (F(1),1-F(1,n**2)):
                trace, z = obs(go,q)
                t0,z0 = predicted(go,q)
                error = F(32,n**(6 if q==1 else 2))
                require(0 <= trace-t0 <= error)
                require(0 <= z-z0 <= 8*error)
                count += 1
            if go==ordinary:
                print(n,"finite kernel mass",float(predicted(go,F(1))[0]))
    print("passed",count,"exact rational trace and determinant pairs")


if __name__=="__main__":
    run()
