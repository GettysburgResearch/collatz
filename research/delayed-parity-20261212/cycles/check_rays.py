"""Test odd ratio returns and phase-dependent modular carry collisions."""
from collections import Counter,defaultdict
from fractions import Fraction as F
from itertools import product
from functools import lru_cache

def slopes(t):
    groups=defaultdict(set)
    for u in product((1,2,3),repeat=t):
        c=e=0
        lo=hi=r=F(1)
        for a in u:
            c=3*c+(1<<e)
            e+=a
            r*=F(3,1<<a)
            lo=min(lo,r)
            hi=max(hi,r)
        if hi<=4*lo:
            groups[e].add((c,lo,hi))
    return {F(y,x) for g in groups.values()
            for (x,lx,hx),(y,ly,hy) in product(g,repeat=2)
            if x<y<4*x and max(hx*x,hy*y)<=4*min(lx*x,ly*y)}

def ilog(q):
    h=q.numerator.bit_length()-q.denominator.bit_length()
    assert h>=0 and q>=1
    return h-int(2**h>q)

def intervals(q,n):
    values={F(1),F(2)}
    for k in range(n+1):
        for a in (F(1),q):
            v=a*3**k
            values.add(2**(ilog(v)+1)/v)
    vals=sorted(values)
    for left,right in zip(vals,vals[1:]):
        def cal(x):
            vs=[ilog(x*3**j) for j in range(n+1)]
            return tuple(v-u for u,v in zip(vs,vs[1:]))
        yield right/left,ilog(q*left),cal(left),cal(q*left)

@lru_cache(None)
def carries(word):
    prior=[(0,0)]
    b=0
    for j,w in enumerate(word):
        prior=[(3*c+(d<<b),d) for c,p in prior for d in (0,1)
               if not (j and word[j-1]==1 and p>d)]
        b+=w
    return tuple(c for c,p in prior)

@lru_cache(None)
def sizes(q,k,word,other):
    a,b=q.numerator,q.denominator<<k
    points=[a*x-b*y for x in carries(word) for y in carries(other)]
    return tuple(max(Counter(t%mod for t in points).values()) for mod in (1<<sum(word),3**len(word)))

@lru_cache(None)
def log_up(x):
    # Upper bound for 4096 log_2(x), computed entirely with integers.
    return ((x.numerator**4096).bit_length()
            -(x.denominator**4096).bit_length()+1)


def test(q,n):
    costs=[0,0]
    for ratio,k,word,other in intervals(q,n):
        factor=log_up(ratio)
        for j,v in enumerate(sizes(q,k,word,other)):
            costs[j]+=factor*log_up(v)
    return min(costs)*1000 < 528*4096**2*n


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    assert 2**1584 < 3**1000
    # Check 100 lifts of the local example in RAYS.
    def first_two(z):
        out=[]
        for _ in range(2):
            v=3*z+1
            out.append((v&-v).bit_length()-1)
            z=v>>out[-1]
        return z,out
    for z in range(15,1600,16):
        x,u=first_two(5*z)
        y,v=first_two(7*z)
        assert u==[1,2] and v==[2,1] and 5*y==7*x
    assert not slopes(1)
    expected={2:(3,6),3:(18,7),4:(110,8),5:(544,11)}
    seen=set()
    for t in range(2,6):
        counts=Counter()
        for q in sorted(slopes(t)-seen):
            for n in range(6,13):
                if test(q,n):
                    counts[n]+=1
                    break
            else:
                raise AssertionError(("uncertified slope",q))
        assert (sum(counts.values()),max(counts))==expected[t]
        print("length",t,"new slopes",sum(counts.values()),"block lengths",sorted(counts.items()))
        seen.update(slopes(t))
