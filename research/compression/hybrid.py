"""Exact numerical inequalities in Hybrid and Runs. No asymptotic claims."""
from fractions import Fraction as Q
from math import comb
from check import constants


def schedule():
    rows = [
        ('-.22','-.13',20,3,'.70'),
        ('-.13','-.05',20,6,'.80'),
        ('-.05','0',14,16,'.80'),
        ('0','.0324',10,None,'.80')]
    for lo,hi,q,m,z in rows:
        low,high = (1+Q(lo))/Q('1.585'), (1+Q(hi))/Q('1.584')
        r = max(abs(2*low-1),abs(2*high-1))
        assert all(comb(q,2*j)*r**(2*j) <= comb(q//2,j) for j in range(q//2+1))
        a = 1-Q(2,q)
        mass = a if m is None else (a-a**(m+1))/(1-a**(m+1))
        assert Q(z) <= mass < Q('.87') and mass*(1+max(0,Q(hi))) < Q('.87')
        if m is not None:
            assert 1+(m+1)*Q(lo) >= Q('.09')
        print("binary",lo,hi,"minimum marginal",z)
    for lo,hi,a in [('.0324','.05',Q(3,10)),('.05','.075',Q(2,7))]:
        p = (1+Q(hi))/Q('1.584')
        r = 1/(2-p)
        S = 1-3*r*(1-r)
        q = 2/(1-a)
        assert ((q-1)*S)**a.denominator * 2**a.numerator < 1
        assert Q(2,7) <= a and a*(1+Q(hi)) < Q('.87')
        print("ternary",lo,hi,"marginal",a)


def quad(x):
    return Q('1.14')*x*x+Q('.16')*x


def margins():
    eps = Q('1e-5')
    bot = -Q('.16')/(2*Q('1.14'))
    assert Q('-.13') < bot < Q('-.05') and quad(bot) >= -Q('.0057')
    assert min(quad(Q('-.22')),quad(Q('.075'))) >= Q('.0184')
    assert Q('.86')*Q('.0184')-Q('.14')*Q('.0057')-eps > Q('.014')
    f = Q('.0324')
    assert Q('.16') + 2*Q('1.14')*f < Q('.4')*Q('.95')
    lows = [
        quad(Q('-.13'))+Q('.025')*Q('.70'),
        quad(bot)+Q('.025')*Q('.80'),
        quad(f)+Q('.4')*(Q('.05')-Q('.95')*f),
        quad(f)+Q('.15')*Q('.05')*(1+f),
        quad(Q('.05'))+Q(1,7)*Q('.05')*Q('1.05')]
    assert min(lows) > Q('.01406') and min(lows)-eps > Q('.014')
    assert Q('.014')*Q('1.585')/Q('.773')+eps < Q('.03')
    assert Q('.773')/(2*Q('1.585')) > Q('.16')
    assert Q('.774')/Q('1.584') < 1
    print("smallest regular lower bound",min(lows),float(min(lows)))


def geometric():
    from itertools import product
    for k in range(1,12):
        for word in product([0,1],repeat=k):
            a = z = 0
            for i,bit in enumerate(word):
                if bit:
                    z = 3*z+2**i
            q = sum(word)
            previous = 0
            j = 0
            for i,bit in enumerate(reversed(word),1):
                if bit:
                    u = pow(2,k-previous,3)
                    assert (z-a)//3**j % 3 == (u*(-1)**(i-previous)) % 3
                    a += 3**j * 2**(k-i)
                    previous,j = i,j+1
            assert z == a and j == q
    print("4094 reverse gap expansions")


if __name__ == "__main__":
    assert __debug__
    constants()
    schedule()
    margins()
    geometric()
