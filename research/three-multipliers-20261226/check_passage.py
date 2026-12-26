"""Finite audits for SparsePassage.md, independent of the external bound."""
from collections import Counter
from check_broadcast import T


def odd(x):
    return x//(x&-x)


def check_floors():
    checked=0
    for m in range(2,15):
        n=1<<m
        patterns=set()
        tables=[Counter() for _ in range(m+1)]
        sets=[set() for _ in range(3)]
        for x in range(n,2*n):
            y=x;code=q=0;live=True
            for j in range(m+1):
                if live:
                    tables[j][y,q]+=1
                    for k,targets in enumerate(({n,2*n-1},{3*n},set(range(n,n+11)))):
                        if y in targets:sets[k].add(x)
                if j==m:break
                live=live and y>=n
                code=code*2+y%2;q+=y%2
                y=T(y)
            patterns.add(code)
        assert len(patterns)==n
        for j,c in enumerate(tables):
            assert 3*max(c.values(),default=0)<=3+2*j
            checked+=len(c)
        for k,r in enumerate((2,1,11)):
            assert 6*len(sets[k])<=r*(m+2)*(m+1)*(3+2*m)
    print('Nonempty (shell,time,endpoint,odd-count) fibers checked',checked)


def passage():
    E={1,2,5,6,10,11,27,52,73,88,315,371,1567,3072,6143,10000}
    E.update(3**j-1 for j in range(1,15))
    E.update(2**j+3 for j in range(3,20))
    def marked(v):
        if v in E:return True
        w=3*v+1
        while w%2==0:
            w//=2
            if w in E:return True
        return False
    cnt=direct=initial=protected=even=0
    for x in range(1,16385):
        path=[x]
        while path[-1]!=1:
            path.append(T(path[-1]))
            assert len(path)<2000
        firstodd=next(i for i,v in enumerate(path) if v%2)
        assert path[firstodd]==odd(x)
        for M in (2,7,16,63,128,250,769,1536):
            j=next(i for i,v in enumerate(path) if v%2 and v<=M)
            k=next((i for i,v in enumerate(path[:j]) if v in E),j)
            cnt+=1
            if k==j:continue
            direct+=1
            if k<firstodd:
                initial+=1;continue
            i=max(i for i in range(k+1) if path[i]%2)
            even+=int(i!=k)
            assert marked(path[i])
            low=min(v for v in path[:i+1] if v%2)
            R=1<<(low.bit_length()-1)
            assert 2*R>M
            l=next(i for i,v in enumerate(path) if v%2 and v<=2*R)
            assert l<=i and R<=path[l]<2*R and min(path[l:i+1])>=R
            protected+=1
    assert initial+protected==direct and even>0
    print('Stopped-path tests',cnt,'with encounter',direct,'initial',initial,
          'dyadic witnesses',protected,'of which intermediate even',even)


def inverse():
    a,b=1,2
    levels=[{y} for y in range(1,257)]
    sizes=[]
    for j in range(21):
        sizes.append(max(map(len,levels)))
        assert sizes[-1]<=a
        levels=[{2*y for y in s}|{(2*y-1)//3 for y in s if y%3==2} for s in levels]
        a,b=b,a+b
    print('Max inverse counts at depths 0 to 20 for targets 1 to 256',sizes)


if __name__=='__main__':
    if not __debug__:raise RuntimeError('Keep assertions enabled')
    check_floors()
    passage()
    inverse()
