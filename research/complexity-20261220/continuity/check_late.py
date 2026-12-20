"""Finite checks of the late profile and symmetric difference identities.

The atomic positions and scale mixture below are synthetic. They check the
algebra without presuming any actual nontrivial cycle or escaping launch.
"""
from fractions import Fraction as F
from itertools import product

half=F(1,2)
# A symmetric discrete paired law with E[w^2]=1/2.
# Include distinct positive positions in the off-diagonal moment.
positions=[(1,1,F(1,10)),(1,2,F(1,25)),(2,1,F(1,25)),
           (2,2,F(1,20)),(0,0,F(77,100))]
# E[w^2] = .1 + .04 + .16 + .2.
# A mark is (cycle coefficient, scaled escape speed).
marks=[(1,0,F(1,3)),(F(1,1800),0,F(1,4)),
       (0,0,F(1,4)),(0,F(1,5),F(1,6))]


def paired():
    for w,v,p in positions:
        if w==v:
            for g,s,q in marks:
                yield w,v,g,s,g,s,p*q
        else:
            for (g,s,q),(h,r,u) in product(marks,repeat=2):
                yield w,v,g,s,h,r,p*q*u


def shortfall(w,g,s,L):
    if g:
        return max(0,min(w,g*w+(1-g)*L))
    return max(0,min(w,L-s*(w-L)))


def response(L):
    cross=moment=0
    for w,v,g,s,h,r,p in paired():
        a=shortfall(w,g,s,L)
        b=shortfall(v,h,r,L)
        cross+=p*a*b
        moment+=p*a*a
        if L<=0:
            assert a==max(0,g*w+(1-g)*L)
    return 1-cross/moment


def run():
    assert sum(q for w,v,q in positions)==sum(p for *_,p in paired())==1
    assert sum(p*w*w for w,v,p in positions)==half
    I=1-2*sum(p*w*v for w,v,p in positions)
    K=sum(p*w*v for w,v,p in positions if w!=v)
    p=marks[0][-1]
    m1=sum(q*g for g,s,q in marks)
    m2=sum(q*g*g for g,s,q in marks)
    assert response(0)==I+2*K*(1-m1*m1/m2)
    assert response(-1)==I+2*K*(1-p)
    assert response(-1)>response(0)
    # Check the corner formula with decreasing epsilons.
    slope=4*m1/m2*marks[2][-1]*sum(q*v for w,v,q in positions if w>0 and w!=v)
    assert slope>0
    for step in [F(1,10**k) for k in range(5,10)]:
        estimate=(2*response(0)-response(step)-response(-step))/step
        assert abs(estimate-slope)<100*step
    print("Synthetic paired profile, late plateau and corner checks passed")


if __name__=="__main__":
    assert __debug__
    run()
