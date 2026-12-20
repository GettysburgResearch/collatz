"""Exact small parity/fixed-edge checks and deterministic source sampling."""
from fractions import Fraction as F
from random import Random


def step(x):
    return (3*x+1 if x&1 else x)//2


def walk(x,t):
    q = 0
    for _ in range(t):
        q += x&1
        x = step(x)
    return q,x


def parity(x,t):
    for _ in range(t):
        x = step(x)
    return x&1


def exact(r,s,a,b,h):
    yes = absorbed = 0
    for v in range(1<<(h+1)):
        x = 3**a*v+r
        y = 3**b*v+s
        p,w = walk(x,h)
        q,z = walk(y,h)
        yes += (w^z)&1
        absorbed += (w==z and a+p==b+q)
        assert (parity(x+(3**a<<h),h) ^ (w&1))==1
    return F(yes,2**(h+1)),F(absorbed,2**(h+1))


def test_bound():
    for eps in (F(1,10), F(1,50), F(1,200)):
        beta=F(1,2)-eps/4
        gamma=(1+2*beta)/2
        B=int(10/(1-gamma))
        # Match every coefficient of (1+u)^2 (H_s - H_xx/4) s/H.
        p=[gamma/2-beta,B*(1-gamma)-2*beta-gamma/2,B-beta]
        assert min(p)>0
        for u in [F(i,8) for i in range(100)]+[F(10**6)]:
            lhs=-beta+B*u/(1+u)+gamma/(2*(1+u))-(B+1)*gamma*u/(1+u)**2
            assert lhs*(1+u)**2==sum(c*u**i for i,c in enumerate(p))


def test_lifts():
    nclaims=0
    rng=Random(20261220)
    for k in (4,10,15,25,128):
        for _ in range(100):
            x=rng.randrange(1,1<<k)
            v=rng.randrange(1<<40)
            h=rng.randrange(1,40)
            q,z=walk(x,k)
            a=x+(v<<k)
            assert walk(a,k)==(q,z+3**q*v)
            assert parity(a,k+h)==parity(z+3**q*v,h)
            assert parity(a,k+h)==parity(a+(1<<(k+h+1)),k+h)
            nclaims+=1
    print("simple lifts",nclaims)


def compare():
    for k in (4,8,12):
        for x in (2,6,8):
            a,r=walk(x,k)
            b,s=walk(x+1,k)
            E=exact(r,s,a,b,k)
            direct=F(sum(parity((v<<k)+x,2*k)^parity((v<<k)+x+1,2*k)
                         for v in range(1<<(k+1))),2**(k+1))
            assert E[0]==direct
            print("k, low edge, differing bit, merged with counts",k,x,*E)
    # A small identity check of the relation between a row and its kernel.
    for n in (3,4,5):
        k,h=5*n,8
        rows=[[parity((v<<k)+x,k+h) for x in range(1<<n,2<<n)]
              for v in range(1<<(h+1))]
        m=1<<n
        variance=sum(sum(row)*(m-sum(row)) for row in rows)
        disagreements=sum(sum(a^b for a in row for b in row) for row in rows)
        assert disagreements==2*variance
        cols=list(zip(*rows))
        for i in range((n+2)//3,(2*n+2)//3):
            d=sum(row[x]^row[x^(1<<i)] for row in rows for x in range(m))
            c=sum(sum((1-2*a)*(1-2*b) for a,b in zip(col,cols[j^(1<<i)]))
                  for j,col in enumerate(cols))
            assert c+2*d==len(rows)*m
        print("octave, sum of row variances / number of rows",n,F(variance,len(rows)*m*m))


if __name__=="__main__":
    test_bound()
    test_lifts()
    compare()
