"""Bounded checks of arithmetic in ExtraSlack.md. Python 3.9+.
The checks are for identities and sample counts only, not for asymptotic estimates.
"""
from math import comb,factorial

def v2(x):
    return (x & -x).bit_length()-1

def binomial_polynomial(C,k,J):
    modulus=1<<J
    out=[0]*(k+1)
    falling=[1]
    for i in range(k+1):
        f=factorial(i)
        e=v2(f)
        coeff=(C**i>>e)*pow(f>>e,-1,modulus)
        for j,a in enumerate(falling):
            out[j]=(out[j]+coeff*a)%modulus
        falling=[a-i*b for a,b in zip([0]+falling,falling+[0])]
    return out

def coefficient_checks():
    total=0
    for d in [1,2,3,6,10,27]:
        for R in [4,5,6]:
            r=R+2+v2(d)
            for k in [1,2,3,5,7,12,20]:
                J=k*r+1
                C=pow(3,d*(1<<R),1<<J)-1
                assert v2(C)==r and r>k.bit_length()-1
                poly=binomial_polynomial(C,k,J)
                assert [v2(a)for a in poly]==[r*i-v2(factorial(i))for i in range(k+1)]
                for t in [0,1,2,3,17,83,121]:
                    actual=pow(C+1,t,1<<J)
                    assert actual==sum(a*t**i for i,a in enumerate(poly))%(1<<J)
                    assert actual==sum(comb(t,i)*C**i for i in range(k+1))%(1<<J)
                    total+=1
    return total

def trajectory_checks():
    count=0
    for ell in range(256,4096):
        y=3**ell-1
        x=y
        q=high=0
        H=64
        # Track the signed error multiplied by the current power of two.
        u=-1
        for i in range(H):
            high+=int(abs(u)>(1<<i))
            e=x%2
            x=((1+2*e)*x+e)//2
            u=(1+2*e)*u+(e<<i)
            q+=e
        assert x>1 and u==(x<<H)-3**(ell+q)
        assert high<=3*q+3
        count+=1
    return count

if __name__=="__main__":
    print("polynomial evaluations",coefficient_checks())
    print("finite prefixes",trajectory_checks())
