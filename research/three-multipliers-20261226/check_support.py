"""Small exact checks of PolynomialSupport.md. Python 3.10+."""
from check_constant import grids,M
from check_three_units import T


def projections():
    h=(M&-M).bit_length()-1
    m=M>>h
    r=m.bit_length()
    p=10
    target=grids()[2]
    rho=target%(1<<h)
    step=1<<(h+p*r)
    coef=((target-rho)//(1<<h))*pow(2**(r*p),-1,m)%m
    base=(step*m<<300)+step*coef+rho
    assert base%M==target
    for bits in range(1<<p):
        a=sum(((bits>>i)&1)<<(r*i) for i in range(p))
        b=sum(((bits>>i)&1)<<(5*i) for i in range(p))
        X=base+M*a
        Y=(6<<200)+5+24*b
        for i in range(p):
            bit=(bits>>i)&1
            assert ((X>>(h+r*i))% (1<<r))==m*bit
            assert ((Y>>(5*i+3))%4)==3*bit
    print('projected fields verified',1<<p)


def transfer():
    E={x:T(x+2) for x in range(3,1000,16)}
    E.update({x+2:T(x) for x in range(3,1000,16)})
    def path(x,L,f):
        z=[x]
        for _ in range(L):z.append(f(z[-1]))
        return z
    def W(x):
        return E.get(x,T(x))
    H=30
    tails={x:path(x,H,W) for x in E}
    restarts={x:path(E[x],H,T) for x in E}
    used=0
    for x in range(1,4097):
        L=x.bit_length()
        truth=path(x,L,W)
        ordinary=path(x,L,T)
        pos=next((i for i,y in enumerate(ordinary[:-1]) if y in E),None)
        if pos is not None:
            used+=1
            selected=ordinary[:pos]+tails[ordinary[pos]][:L-pos+1]
        else:
            selected=ordinary
        assert selected==truth
        seq=ordinary
        index=0
        for y in truth:
            assert seq[index]==y
            if y in E:seq= restarts[y];index=0
            else:index+=1
    print('full trajectory equalities for both methods',4096,'touching an edit',used)


if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    projections()
    transfer()
