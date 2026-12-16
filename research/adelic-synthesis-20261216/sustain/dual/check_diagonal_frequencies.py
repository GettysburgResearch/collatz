"""Exact finite checks for DIAGONAL_FREQUENCIES. No asymptotic inference."""
from fractions import Fraction as Q
from itertools import combinations
from math import gcd
from random import Random


def norm(value, p):
    assert value
    n,d = abs(value.numerator),value.denominator
    a = Q(1)
    while n%p == 0:
        n //= p
        a /= p
    while d%p == 0:
        d //= p
        a *= p
    return a


def order2(q, cutoff):
    return min((abs(q.numerator) & -abs(q.numerator)).bit_length()-1, cutoff) if q else cutoff


def lattice(D,k,l,n):
    # Compare the integer cells with all the record constraints at both y edges.
    threshold=2**(10+k+2*l)*3**(l+2)
    m=n*k
    records={}
    sites=[]
    for j in range(n):
        prev=None
        for h in range(1,n+1):
            den=1<<(k*h)
            num=3**(j+l*h)
            z,r=divmod(D*num,den)
            if threshold*min(r,den-r)>=den:
                prev=None
                continue
            v=Q((z+(2*r>den))*den,num)
            assert (prev is None or prev==v) and v!=D
            prev=v
            if v not in records:
                records[v]=(order2(v,m),norm(v,3) if v else Q(1),8*abs(v-D))
            sites.append((h,j,v))
    for h,j,v in sites:
        R,b,c=records[v]
        # Lower left corner tests B, upper right in y at the left x tests C.
        assert R>=k*h
        assert b<=3**(l*(h-1)+j+l)
        assert c*3**(j+l+1+l*(h-1)) <= 1<<(k*(h-1))
    # Boxes in the three coordinate directions cannot overlap in their interiors.
    # The inequality below is the product-formula obstruction to that overlap.
    for v,u in combinations(records,2):
        R,b,c=records[v]
        S,d,e=records[u]
        assert Q(1,1<<min(R,S))*max(b,d)*max(c,e)>=1
    return len(sites),len(records),records


def root_test(block):
    # The actual product of the local linear forms is at most
    # the product of the stored bounds, with a different root at each place.
    rs=[x[0] for x in block]
    bs=[x[1] for x in block]
    cs=[x[2] for x in block]
    values=[x[3] for x in block]
    a=block.index(max(block,key=lambda u:u[0]))
    b=bs.index(min(bs))
    c=cs.index(min(cs))
    actual=expected=Q(1)
    for i,v in enumerate(values):
        if i!=a:
            actual*=norm(v-values[a],2)
            expected*=Q(1,1<<rs[i])
        if i!=b:
            actual*=norm(v-values[b],3)
            expected*=bs[i]
        if i!=c:
            actual*=abs(v-values[c])
            expected*=cs[i]
    assert 0<actual<=expected
    scale=Q(max(bs),1<<min(rs))
    vector=[scale*(v-values[0]) for v in values[1:]]
    assert all(v.denominator==1 for v in vector)
    g=gcd(*(abs(v.numerator) for v in vector))
    assert g>=1 and max(map(abs,vector))<=max(cs)*scale
    assert g*norm(Q(g),2)*norm(Q(g),3)>=1


def run():
    rng=Random(830022)
    cells=points=unique=cases=lists=anchors=0
    for k,l in [(2,1),(3,1),(4,2),(5,3),(8,1),(11,2)]:
        for n in (24,56,100):
            ds=[1,3,5,17,161,3**(2*n),3**(3*n)+2]
            for i in (n//4,n//2,n,2*n):
                ds.extend([2**i+1,2**i-1,2**(2*i)*3**i+1])
            for step in (7,10,12,14,19):
                ds.append(1+sum(2**(k*i) for i in range(step,n+1,step)))
                ds.append(1+sum(2**(k*i) for i in range(step,n+1,step) if (i//step) & (i//step-1)==0))
            for _ in range(5):
                ds.append(2*rng.getrandbits(n*k)+1)
            for D in ds:
                hits,count,recs=lattice(D,k,l,n)
                cells+=n*n
                cases+=1
                points+=hits
                unique+=count
                rows=sorted((r,b,c,v) for v,(r,b,c) in recs.items())
                for first in range(len(rows)):
                    for length in [2,3,5]:
                        block=rows[first:first+length]
                        if len(block)!=length:
                            continue
                        root_test(block)
                        lists+=1
                        # y=alpha*j, t=k*u, j=l*u. Then B_anchor=0,
                        # 2^C_anchor=2^{-k*u}. These are exact dyadic values.
                        anchor=(0,Q(1),Q(1,1<<k),Q(D))
                        root_test([anchor]+block)
                        anchors+=1
    print("rectangles, cells, marked cells, records, lists, anchored lists")
    print(cases,cells,points,unique,lists,anchors)
    assert lists>100


if __name__=="__main__":
    run()
