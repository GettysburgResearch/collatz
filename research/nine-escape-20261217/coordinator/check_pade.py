"""Exact tests for P1 using small approximants. Standard Python 3.10+."""
from fractions import Fraction as F
from math import prod


def mul(a,b):
    r = [F(0)] * (len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            r[i+j] += x*y
    return r


def add(a,b,sign=1):
    r = [F(0)]*max(len(a),len(b))
    for i,x in enumerate(a):
        r[i] += x
    for i,x in enumerate(b):
        r[i] += sign*x
    return r


def deriv(a):
    return [i*x for i,x in enumerate(a)][1:]


def kernel(mat):
    # Only small examples are used, so solve by ordinary rational elimination.
    rows = [list(row) for row in mat]
    piv = []
    for j in range(len(rows[0])):
        k = len(piv)
        idx = next((i for i in range(k,len(rows)) if rows[i][j]),None)
        if idx is None:
            continue
        rows[idx],rows[k] = rows[k],rows[idx]
        pivot = rows[k][j]
        rows[k] = [F(x,pivot) for x in rows[k]]
        for i in range(k+1,len(rows)):
            if rows[i][j]:
                rows[i] = add(rows[i],rows[k],-rows[i][j])
        piv.append(j)
    x = [F(0)]*len(rows[0])
    x[next(i for i in range(len(x)) if i not in piv)] = F(1)
    for j,row in reversed(list(zip(piv,rows))):
        x[j] = -sum(a*b for a,b in zip(row,x))
    return x


def audit(c,e,p,D,J):
    m = len(c)
    d = sum(e)//p
    assert sum(e)==d*p and 0<d<m and J>D and 2*D-d+2>J
    H = [F(1)]
    L,G = [F(1)],[]
    for a,b in zip(c,e):
        alpha = F(b,p)
        series = [F(1)]
        for j in range(1,J+1):
            series.append(series[-1]*a*(alpha+1-j)/j)
        H = mul(H,series)[:J+1]
        G = add(mul(G,[a,1]),L,alpha)
        L = mul(L,[a,1])
    for j,h in enumerate(H):
        assert (h*p**(2*j)*3**((m-1)*j)).denominator == 1
    mat = [[F(i==j) for i in range(D+1)] +
           [H[j-i] if j>=i else F(0) for i in range(D-d+1)]
           for j in range(J)]
    v = kernel(mat)
    P,Q = v[:D+1][::-1],v[D+1:][::-1]
    R,S = mul(L,deriv(P)),add(mul(L,deriv(Q)),mul(G,Q))
    assert any(add(mul(P,S),mul(Q,R),-1))
    for a,b in [(P,Q),(R,S)]:
        assert all(x==0 for x in add(a[::-1],mul(b[::-1],H))[:J])
    # At two, a convergent truncated root to certified precision.
    for A in [7,13]:
        z = F(2**A,5)
        y = sum(h*z**i for i,h in enumerate(H))
        err = y**p - prod((1+a*z)**b for a,b in zip(c,e))
        assert err.denominator%2 and err.numerator % (2**((A-2)*(J+1)))==0


def main():
    count = 0
    for p in (2,3,5,7):
        for m in (2,3,4):
            # Shifts arising from two different words of halving counts.
            for gaps in ([1,2,3],[3,1,2]):
                c = [F(0)]
                a = 0
                for i in range(1,m):
                    c.append(c[-1]+F(2**a,3**i))
                    a += gaps[i-1]
                for e in [(1,p-1)+tuple([0]*(m-2)),
                          (p-1,)*(m-1)+((m-1)%p,)]:
                    audit(c,e,p,15,27)
                    count += 1
    print('Exact small Padé and differentiated pairs:',count)


if __name__=='__main__':
    main()
