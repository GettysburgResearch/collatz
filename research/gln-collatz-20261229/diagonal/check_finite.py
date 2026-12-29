"""Exact finite checks at small cutoffs, with no numerical quadrature."""
from fractions import Fraction as Q
from collections import defaultdict

def direct(n,clock,k):
    a=Q(4,3)**k
    b=a*Q(4,3)
    terms={}
    def walk(j,s,z,m):
        if j:
            y=(z*pow(2**s,-1,m))%m
            if y%2==0:
                y+=m
            den=y*(1<<s)-z
            assert den%m==0 and den>0
            x=den//m
            assert x%2==1
            ratio=Q(y*(1<<s),den)
            if ratio>a:
                assert (x,j) not in terms
                terms[x,j]=Q(m,y*y*(1<<s))*(min(b,ratio)-a)
        if j==n:
            return
        for gap in range(1,clock-s+1):
            walk(j+1,s+gap,(z<<gap)+m,3*m)
    walk(0,0,0,1)
    return terms

def inverse(n,clock,k):
    # If W>0 and k>=3, then x=(y-Z) 2^s/3^j <= 2^(s-j)/(A-1)
    a=Q(4,3)**k
    out={}
    for x in range(1,2**clock,2):
        y=x
        s=0
        for j in range(1,n+1):
            v=3*y+1
            g=(v&-v).bit_length()-1
            s+=g
            if s>clock:
                break
            y=v>>g
            t=Q((1<<s)*y,3**j*x)
            if t>a:
                out[x,j]=min(1-a/t,a/(3*t))/(x*y)
    return out

def W(t):
    return max(Q(0),min(1-1/t,Q(1,3)/t))

def run():
    assert Q(288,1000)/(9*(Q(1,27)-Q(1,2*27**2)))+Q(1,36)<Q(92,100)
    for q in [Q(1),Q(4,3),Q(7,6),Q(13,12)]:
        assert W(q)+W(q*Q(4,3))*4==1
    for n,clock,k in [(6,12,3),(10,16,3),(10,16,4),(10,16,5),(10,16,6)]:
        u=direct(n,clock,k)
        v=inverse(n,clock,k)
        assert u==v and v
        rows=defaultdict(int)
        for (x,_),mass in u.items():
            rows[x]+=x*mass
        print(f"depth {n}, step cap {clock}, k={k}: {len(u)} terms, "
              f"{len(rows)} sources, normalized sum {sum(u.values())/n}")
if __name__=="__main__":
    run()
