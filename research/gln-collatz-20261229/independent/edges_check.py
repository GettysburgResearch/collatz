"""Finite replay of the arithmetic used in Arcs, Edges and Escaping.

No polynomial independence or analytic input is tested by this script.
"""
from contact_check import sign


def shortcut_num(n,m):
    """Return numerator of T(n/m), keeping m odd."""
    return (3*n+m)//2 if n%2 else n//2


def trit_lift():
    # Arcs §1, second property.
    for r in range(3):
        c=3*r+2
        u=0
        for _ in range(2):
            gap=next(g for g in range(1,7) if (2**g*c)%9==4)
            c=(2**gap*c-1)//3
            u+=gap
        assert 0<c<2**u and c%2 and u<=12
        for n in range(70):
            x=2**u*n+c
            y=9*n+3*r+2
            v=x
            for _ in range(u):
                v=shortcut_num(v,1)
            assert v==y
            assert sign(6*n+2*r+1)==(-1)**(u+1)*sign(x)
        print("trit row, binary length, binary residue",r,u,c)
    for x in range(1,20000,2):
        y=3*x+1
        B=(y&-y).bit_length()-1
        y//=2**B
        assert y%2 and (2**B*y)%3==1
        assert sign(x)==(-1)**B*sign(y)


def offset(q,l):
    return 2**(l+1)*(3**(q-1)-2**(q-1))+3**(q-1)


def check_words(q,h,m,y):
    """Use y/m as the seed of Edges §3. y is odd and not divisible by 3."""
    assert y%2 and y%3 and m%2 and m%3
    Q=3**q
    full=2*3**(q-1)
    orbit={}
    for k in range(1,1+full):
        key=(pow(2,h*k,Q)*y*pow(m,-1,Q))%Q
        if key in orbit:break
        orbit[key]=k
    ls=[l for l in range(full) if offset(q,l)%Q in orbit]
    assert len(ls)==len(orbit)
    # Pick a selection of classes and check actual integer trajectories.
    sample=ls[:6]+ls[-6:]
    L=q+max(ls)+4
    checked={}
    for l in sample:
        c=offset(q,l)
        k=orbit[c%Q]
        while h*k<L+5:k+=len(orbit)
        D=h*k
        num=2**D*y-c*m
        assert num%Q==0
        x=num//Q
        assert x%2
        residue=x%(2**L)
        if residue in checked:assert checked[residue]==l
        checked[residue]=l
        z=x
        for i in range(D):
            odd=i==0 or l<i<l+q
            assert z%2==int(odd)
            z=shortcut_num(z,m)
            if i+1==L:assert z==y*2**(D-L)
        assert z==y
    assert len({offset(q,l)%Q for l in ls})==len(ls)
    return len(ls)


def inverse_blocks():
    """Exact h-step walk and both unit reads in Escaping §1."""
    for m in (1,5,7,11,13,19,25,49,101):
        h=12+m.bit_length()
        for y in range(1,300):
            if y%3==0:continue
            B=next(g for g in range(h-5,h+1) if 2**g*y%9==4*m%9)
            x=(2**h*y-2**(h-B)*m)//3
            assert x%3 and 2*y<x and 3*x<=2**h*y
            z=x
            odds=0
            for _ in range(h):
                odds+=z%2
                z=shortcut_num(z,m)
            assert z==y and odds==1
            b=1 if y%3==2*m%3 else 2
            x=(2**b*y-m)//3
            assert x%2 and 3*x>-m
            z=x
            for _ in range(b):
                z=shortcut_num(z,m)
            assert z==y
    print("reverse blocks and unit-series reads passed")


if __name__=="__main__":
    if not __debug__:raise SystemExit("Enable assertions")
    trit_lift()
    inverse_blocks()
    print("q, available offset classes at h=1,6,18,24 for m=1,5,7,13")
    for q in range(2,8):
        print(q,*[check_words(q,h,m,y) for h,m,y in
                  ((1,1,-1),(6,5,7),(18,7,5),(24,13,-17))])
