"""Finite identities behind CONCENTRATION and the estimates on translated intervals."""
from math import cosh, exp, log, log2, sqrt
from random import Random
from check_kernel import walk


def entropy_rows():
    rng=Random(952213)
    seen=states=0
    for n in (2,3,5,8):
        I=range((n+2)//3,(2*n+2)//3)
        for k in range(n+1,n+7):
            a=[[ ] for _ in range(1<<(k-n))]
            q=[walk(x,k)[0] for x in range(1<<k)]
            for x in range(1<<k):
                for i in I:
                    assert walk(x,i)[0]==walk(x^(1<<i),i)[0]
                    assert abs(walk(x,i+1)[0]-walk(x^(1<<i),i+1)[0])==1
                    a[x>>n].append(abs(q[x]-q[x^(1<<i)]))
                    states+=1
            L=k-min(I)
            for s in (.002,.09,.41,1.5):
                assert sum(exp(s*z) for w in a for z in w) <= len(q)*len(I)*2*cosh(s)**L
            for b in range(k-n):
                block=sum(sum(w) for w in a[1<<b:2<<b])
                assert block==sum(abs(q[x]-q[x^(1<<i)]) for x in range(1<<(n+b),2<<(n+b)) for i in I)
            for _ in range(6):
                weights=[rng.randrange(1000) for _ in a]
                nu=[z/sum(weights) for z in weights]
                D=sum(w*log(w*len(a)) for w in nu if w)
                assert sum(w*sum(v)/len(v) for w,v in zip(nu,a))<=sqrt(2*L*(D+log(2)))
                seen+=1
    print("Edges, tilted laws, 5 mu - 1",states,seen,5*(1-log2(3)/2)-1)


if __name__=="__main__":
    entropy_rows()
