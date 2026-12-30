"""Compare unsigned and centered clock-labelled matrices with exact fractions."""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import combinations

def inverse(n,M,cap):
    out=defaultdict(int)
    for s in range(n,cap+1):
        if not n and s:continue
        for cuts in (combinations(range(1,s),n-1) if n else [()]):
            times=cuts+(s,) if n else ()
            B=sum(3**i<<(s-u) for i,u in enumerate(times))
            a=(B*pow(2,-s,3**n))%(3**n)
            if a%2==0:a+=3**n
            for y in range(a,2*3**n*M,2*3**n):
                x=((y<<s)-B)//3**n
                assert x>0 and x%2
                r=x%M
                if r%2==0:r+=M
                for mode,den in enumerate([(y<<s)-B,y<<s]):
                    out[y,s,r,mode]+=Q(3**n,den)
    return out

def forward(n,M,cap):
    out=defaultdict(int)
    for x in range(1,2*M*(1<<cap),2):
        s,y=0,x
        for _ in range(n):
            t=3*y+1
            g=(t&-t).bit_length()-1
            s+=g
            if s>cap:break
            y=t>>g
        if s>cap or y>=2*3**n*M:continue
        r=x%M
        if r%2==0:r+=M
        out[y,s,r,0]+=Q(1,x)
        out[y,s,r,1]+=Q(3**n,y<<s)
    return out

def centered(a,M):
    sums=defaultdict(int)
    for (y,s,r,mode),v in a.items():
        sums[y,s,mode]+=v
    out={}
    for key,total in sums.items():
        y,s,mode=key
        col=[a.get((y,s,r,mode),0)-total/M for r in range(1,2*M,2)]
        assert sum(col)==0
        out[key]=col
    return out

def run():
    for M in (3,5,9,15):
        for n in (0,1,3,5,7):
            cap=7*n//4
            a=inverse(n,M,cap)
            b=forward(n,M,cap)
            assert a==b and centered(a,M)==centered(b,M)
            print(M,n,cap,len(a)//2)

if __name__=="__main__":
    run()
