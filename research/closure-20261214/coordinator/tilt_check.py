"""Exact checks for TILT and CEILING, independent of asymptotic estimates."""
from collections import Counter
from fractions import Fraction
from itertools import combinations

def compositions(t, n):
    for cut in combinations(range(1,t), n-1):
        yield tuple(b-a for a,b in zip((0,)+cut, cut+(t,)))

def address(w):
    numerator, clock = 0, 0
    for i,g in enumerate(w):
        numerator = (numerator << g) + 3**i
        clock += g
    return numerator, clock

def label(w):
    num,t = address(w)
    q=3**len(w)
    return (num*pow(2,-t,q)) % q

def check():
    counts=Counter()
    rows=pieces=0
    for t in range(1,17):
        for n in range(1,min(9,t)+1):
            numerators=set()
            for w in compositions(t,n):
                num,clock = address(w)
                assert clock == t and num not in numerators
                numerators.add(num)
                scores=[Fraction(1)]
                for g in w:
                    scores.append(scores[-1]*Fraction(2**g,3))
                assert Fraction(num,1<<t) == sum(1/v for v in scores[1:])/3
                cut=[i for i in range(n+1) if scores[i]==min(scores[i:])]
                assert cut[0]==scores.index(min(scores))
                rows+=1
                for a,b in zip([0]+cut,cut):
                    if a==b:
                        continue
                    v=w[a:b]
                    r=len(v)
                    assert all(scores[k]>scores[b] for k in range(a+1,b))
                    if a:
                        assert scores[b]>scores[a]
                    z=label(v)
                    for y in (z,z+3**r):
                        x=y
                        for g in v:
                            x,rest = divmod((x<<g)-1,3)
                            assert rest==0 and x>0 and x%2
                        d=Fraction(2**sum(v)*y,3**r)-x
                        assert 0<3*d<=r
                        pieces+=1
                    counts[r,sum(v),z] += 0
                for m in (1,2,4,7):
                    for i in range(0,n-m+1,m):
                        j=next(q for q in cut if q>=i)
                        if j==i:
                            assert scores[i+m]>=scores[i]
                        else:
                            assert scores[i+m]/scores[i]>=Fraction(2,3)**(j-i)
            for num in numerators:
                h=Fraction(2**t,3**n)
                if num*3 <= n*(2**t) and num*3 <= n*3**n:
                    key=(n,t,(num*pow(2,-t,3**n))%(3**n))
                    counts[key]+=1
                    assert counts[key] <= n+1
    print("Checked",rows,"words,",pieces,"piece lifts and",len(counts),"clock-address cells.")

if __name__=="__main__":
    check()
