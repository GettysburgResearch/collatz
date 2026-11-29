"""Check one seven-chart mixed-precision lift on the literal positive integers."""
from fractions import Fraction
from random import Random
import json

from check_signed_patterns import move, require, visit_five


# (binary exponent, ternary exponent, rational offset, signed group)
CHARTS = [(0,0,-1,0),(1,0,-4,0),(-1,0,-5,1),(0,-1,Fraction(-5,3),0),
          (1,-1,Fraction(-7,3),0),(-2,0,-5,1),(0,1,-10,1)]


def initial(n, chart):
    e,d,b,_=chart
    x = Fraction(2)**e * Fraction(3)**d * n + b
    require(x.denominator==1 and x>0,'illegal ordinary chart')
    return int(x)


def laws(n,depth,h):
    result=[]
    for chart in CHARTS:
        e,d,_,_=chart
        end,q=move(initial(n,chart),depth+e)
        result.append((end,q+d+h))
    return result


def grouped(forms):
    groups=[set(),set()]
    for form,chart in zip(forms,CHARTS):
        groups[chart[-1]].add(form)
    return len(groups[0])==len(groups[1])==1 and groups[0]!=groups[1]


def native_lift(form):
    W,A=form
    require(0<W<3**A and W%3!=0,'ordinary branch range')
    p,t=W,0
    for _ in range(A):
        c=next(c for c in range(1,7) if (2**c*p)%9==4)
        p=(2**c*p-1)//3
        t+=c
    require(0<p<2**t and move(p,t)==(W,A),'native branch lift')
    return p,t


def main():
    L,s,j,h=198,50,8,3
    K0=L+s
    K=K0+j
    M=2**K*3**h
    rng=Random(290905)
    for trial in range(100000):
        z=rng.randrange(1,2**s)
        n=2**L*z
        if n%3!=2:
            continue
        fs=laws(n,K0,h)
        if grouped(fs) and abs(fs[0][1]-fs[2][1])>j:
            break
    else:
        raise ArithmeticError('group cylinder not found')
    r=n%2**K0
    candidates=[]
    for a in range((3**h<<j)//4,(3**h<<j)//2):
        n=r+a*2**K0
        if n%3**h==2 and M//4<=n<=M//2:
            candidates.append(n)
    for n in candidates:
        if all(move(move(initial(n,g),K0+g[0])[0],j)[1]>0 for g in CHARTS):
            break
    else:
        raise ArithmeticError('CRT interval exhausted')
    fs=laws(n,K,h)
    require(grouped(fs),'final cylinder groups')
    unique=sorted(set(fs));lifts=[native_lift(form) for form in unique]
    D=max(t for _,t in lifts)
    for form,(p,t) in zip(unique,lifts):
        padded=2**(D-t)*p
        for z in [0,1,7]:
            require(move(padded+2**D*z,D)==(form[0]+3**form[1]*z,form[1]),'padding')
    for y in [1,3,27]:
        zs=laws(n+M*y,K,h)
        require(zs==[(W+3**A*y,A) for W,A in fs],'chart high law')
    orders={}
    for z in range(1,10000):
        labels=[visit_five(initial(n+M*z,g)) for g in CHARTS]
        key=(labels[0],labels[2]);require(all(v==key[g[-1]] for v,g in zip(labels,CHARTS)),'group labels')
        if key[0]!=key[1]:orders.setdefault(str(key),z)
        if len(orders)==2:break
    require(len(orders)==2,'both ordinary controls')
    return {'binary_origin':0,'ternary_origin_mod_27':2,'prefix':L,'cylinder_depth':K,
            'charts':[[e,d,str(b),g] for e,d,b,g in CHARTS], 'sampling_trial':trial,
            'representative':str(n),'native_grades':[A for _,A in fs],
            'padded_native_branch_depth':D,'ordinary_visit_five_high_parts':orders}


if __name__=='__main__':
    print(json.dumps(main(),indent=2))
