"""Carry and low-band tests over F_3. Stdlib, no optimized-away asserts."""
from itertools import product


def check(x, info):
    if not x:
        raise ArithmeticError(info)


def digits(x, L):
    return tuple(x // 3**j % 3 for j in range(L))


def interval(L, m, c, h):
    return range((h*3**L-c+m-1)//m, ((h+1)*3**L-c+m-1)//m)


def pure():
    count = 0
    for m,d in [(2,1), (4,2), (8,2), (16,3), (32,4), (64,4)]:
        L = 2*d+5
        for c,h,j in product(range(m),range(m),range(d+1,L-d-1)):
            z = 1 if (2*m+c+1)%3 else 2
            r = interval(L, m,c,h)
            H = 3**(j-1)
            inc = []
            for u in [H,3*H]:
                t = r.start + ((u-z-c)*pow(m,-1,9*H)-r.start)%(9*H)
                check(t in r and t+1 in r, (c,h,j,t))
                def joint(v):
                    return digits(v,L)+digits(m*v+c,L)
                inc.append([a-b for a,b in zip(joint(t+1),joint(t))])
            check([(b-a)%3 for a,b in zip(*inc)] ==
                  [int(i==L+j) for i in range(2*L)], (m,c,h,j))
            count += 1
    return count


def add_row(rows,v):
    while any(v):
        p = next(i for i,a in enumerate(v) if a)
        if p not in rows:
            rows[p] = [(a*v[p])%3 for a in v]
            return
        v = [(a-b*v[p])%3 for a,b in zip(v,rows[p])]


def kernel():
    count = 0
    # Test all banded quadratics at once by computing the kernel
    # of the evaluation matrix, including a free constant column.
    for L,m,w,j in [(6,2,0,3),(7,2,1,4),(8,4,1,4),(8,8,1,4)]:
        terms = [(i,) for i in range(L)]+[
            (i,k) for i in range(L) for k in range(i,min(i+w+1,L))]
        def feat(t):
            d = digits(t,L)
            return list(d)+[d[i]*d[k]%3 for i,k in terms[L:]]
        vals = [feat(t) for t in range(3**L)]
        for c,h in product(range(m),repeat=2):
            rows = {}
            for t in interval(L,m,c,h):
                add_row(rows,[1]+vals[t]+vals[(m*t+c)%3**L])
            rank = len(rows)
            for k,term in enumerate(terms):
                if j in term:
                    v = [0]*(2*len(terms)+1)
                    v[1+len(terms)+k] = 1
                    add_row(rows,v)
                    check(len(rows)==rank,(L,m,w,j,c,h,term))
                    count += 1
    return count


def periods():
    count = 0
    for P,M in [(1,3),(3,3),(3,9),(2,4)]:
        for g in product(range(M),repeat=P):
            v = [0]
            for j in range(3*P*M+1):
                v.append((v[-1]+g[j%P])%M)
            check(v[P*M:]==v[:-P*M], (P,M,g))
            count += 1
    return count


if __name__=="__main__":
    print("PASS pure output vectors",pure())
    print("PASS periodic sequences",periods())
    print("PASS annihilated coefficient tests",kernel())
