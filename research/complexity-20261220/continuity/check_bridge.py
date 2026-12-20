"""Exact finite checks for the prefix restriction of the weighted central residue."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations
from math import comb


def fair(i,a):
    if abs(a)>i or (i-a)%2:
        return F(0)
    return F(comb(i,(i-a)//2),1<<i)


def killed(i,a):
    return fair(i,a)-fair(i,a+2)


def enumerate_words(t,r):
    m=t//2
    all_words=0
    weight=F(0)
    for ones in combinations(range(t),m):
        # Scan every protected prefix.
        height=0
        i=0
        while i<t-r:
            height+=1 if i in ones else -1
            i+=1
            if height<0:
                break
        if height<0:
            continue
        all_words+=1
        # q_later <= l/2 for each omitted letter in the truncated weight.
        assert all(2*(m-k-1)<=t-j-1 for k,j in enumerate(ones) if j<t-r)
        if ones[-1]>=t-2:
            continue
        d=sum((1<<j)*3**(m-k-1) for k,j in enumerate(ones))
        if ((1<<t)-d)%3**m:
            continue
        assert d<(1<<t)
        x=((1<<t)-d)//3**m
        weight+=F(3**m,(1<<t)-d)
        for i in range(t):
            assert x>1 and x%2==int(i in ones)
            x=(3*x+1)//2 if x%2 else x//2
        assert x==1
    return all_words,weight


def rows(limit):
    # Each list contains (start, successive odd counts).
    row=[(1,(0,))]
    for l in range(1,limit+1):
        new=[]
        for y,counts in row:
            new.append((2*y,(0,)+counts))
            if y%3==2 and y!=2:
                new.append(((2*y-1)//3,(0,)+tuple(j+1 for j in counts)))
        yield new
        row=new


def check(limit):
    data=list(rows(limit))
    total=accepted=0
    for r in range(2,limit+1):
        v=defaultdict(F)
        starts=defaultdict(list)
        e=defaultdict(F)
        for l in range(r,limit+1):
            for y,counts in data[l-1]:
                a=l-2*counts[-1]
                if a<0 or any(a+2*counts[i]<i for i in range(l-r+1)):
                    continue
                v[l,a]+=F(1,y)
                starts[l,a].append(y)
            if l>r:
                for a in range(l%2,l+1,2):
                    odd=sum((F(3,2*y-1) for y in starts[l-1,a+1] if y%3==2),F(0))
                    e[l,a]=odd-v[l-1,a+1]/2
                    assert v[l,a]==(v[l-1,a-1]+v[l-1,a+1])/2+e[l,a]
            if l%2:
                continue
            folded=sum(killed(l-r,a)*v[r,a] for a in range(r+1))
            folded+=sum(killed(l-i,a)*d for (i,a),d in e.items())
            assert v[l,0]==folded
            size,wt=enumerate_words(l,r)
            assert size==2**l*sum(killed(l-r,a)*fair(r,a) for a in range(r+1))
            assert wt==v[l,0]
            total+=1
            accepted+=bool(wt)
    print(total,"central cells checked,",accepted,"with nonzero weight")


def first_nonzero():
    # Inverse rows through date 36. Avoid enumerating binomial(36,18) words.
    for l,row in enumerate(rows(36),1):
        xs=[x for x,c in row if 2*c[-1]==l]
        assert xs==([159] if l==36 else [])
    x=y=159
    d=h=0
    for i in range(36):
        if y%2:
            d=3*d+(1<<i)
        h+=2*(y%2)-1
        assert h>=0
        y=(3*y+1)//2 if y%2 else y//2
    assert y==1 and h==0 and (1<<36)-d==x*3**18
    for r in range(2,36):
        z=x
        for _ in range(36-r):
            z=(3*z+1)//2 if z%2 else z//2
        short=0
        for i in range(r):
            if z%2:
                short=3*short+(1<<i)
            z=(3*z+1)//2 if z%2 else z//2
        assert z==1
        error=F(d,1<<36)-F(short,1<<r)
        assert 0<=error and error**2<=16*F(3,4)**r
    print("First nonzero central cell at date 36, start 159 survives all prefixes")


if __name__=="__main__":
    assert __debug__
    check(16)
    first_nonzero()
