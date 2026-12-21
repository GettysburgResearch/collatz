"""Two linear-length encoders. Direct iteration occurs only in the oracle and tests."""
from pathlib import Path
import sys
from functools import lru_cache
sys.path.insert(0, str(Path(__file__).resolve().parents[1]/'oracle'))
from check_deadline import PREFIX, observe


@lru_cache(None)
def schedule(x):
    assert x>=2
    h = x.bit_length()
    for s in range(2*h+50, 2*h+140):
        m = 3**s
        r = (m//x).bit_length()
        if 7*(x << r) <= 8*m and 100*m <= 99*(x << r):
            assert r>=s+7 and r>=40
            return r,s
    raise AssertionError(x)


def code(x,t,r,s,l=0,j0=0):
    n = r+t+l
    m = 3**s
    a = 3**(s-13)
    tail = (a-(1 << (s-13))) << 20
    inv = pow(2,-n,m)
    w = (x+(j0 << t)) << r
    for c in PREFIX:
        C = a*c+tail
        offset = w+(((inv*(C-w))%m) << n)-C
        assert offset%m == 0
        X = ((offset//m-(1 << (n-1))) % (1 << n))+(1 << (n-1))
        if X < 1 << n:
            return X
    raise AssertionError((x,t,r,s,l))


def clock(x,t):
    return code(x,t,*schedule(x))


def confirmation(x,i):
    r,s = schedule(x)
    # Empty set means no question is needed.
    if 3**s >= 1 << (r+i):
        return None
    q = 0
    while 3**(s+q+1) < 1 << (r+i):
        q += 1
    assert 0 <= q < i and 3**(s+q+1) >= 1 << (r+i)
    k = 8*(i+x.bit_length()+16)
    n = (3**(k+q)).bit_length()
    if 100*3**(k+q)>95 << n:
        k += 1
        n = (3**(k+q)).bit_length()
    l = n-(k+7)-i
    assert l>i+x.bit_length() and 100*3**(k+q)<=95 << n
    return code(x,i,k+7,k,l,-pow(3**q,-1,1 << l) % (1 << l))


def search(x,t,ask):
    if x==1:
        return 0
    if t==0 or not ask(clock(x,t)):
        return None
    left,right = 0,t
    while right-left>1:
        j = (left+right)//2
        if ask(clock(x,j)):
            right = j
        else:
            left = j
    Z = confirmation(x,right)
    assert Z is not None
    return right if ask(Z) else None


def run():
    def drop(X):
        return observe(X,X.bit_length())[0]
    count = calls = 0
    def oracle(X):
        nonlocal calls
        calls += 1
        return drop(X) is not None
    for x in list(range(2,501))+[993,837799,(1<<64)-1]:
        y = x
        t = 0
        while y!=1:
            y = (3*y+1 if y&1 else y)//2
            t += 1
        r,s = schedule(x)
        for j in sorted({1,t//2,t-1,t,t+1,2*t}-{0}):
            X = clock(x,j)
            a,b,z,m = observe(X,r)
            assert a is b is None and m==3**s and (z-x)%(1 << j)==0
            d = drop(X)
            assert d==(None if j<t else t+r)
            count += 1
        for j in (t-1,t,t+37):
            prior = calls
            assert search(x,j,oracle)==(t if t<=j else None)
            assert calls-prior<=2+max(0,j-1).bit_length()
        if x in (27,993,837799,(1<<64)-1):
            print("source, hit, prefix, bits at hit",x,t,r,r+t)
    assert search(1,0,oracle)==0
    print(count,"shifted clocks,",calls,"oracle queries in 1506 searches")
    # Both questions are fixed in advance. Ask even when the shorter clock accepts.
    tested = 0
    for x in range(2,102):
        y = x
        tau = 0
        while y != 1:
            y = (3*y+1 if y&1 else y)//2
            tau += 1
        for i in sorted(set(range(1,15)) | {tau,tau+1,tau+2,tau+10}):
            Z = confirmation(x,i)
            c = i>1 and drop(clock(x,i-1)) is not None
            d = Z is not None and drop(Z) is not None
            assert (not c and d)==(i==tau)
            tested += 1
    print(tested,"two-question first-hit tests")
    # Unit test the second encoder without the edge promise, keeping q correct.
    yes = no = 0
    for x in range(2,35):
        for i in range(1,21):
            _,_,y,m = observe(x,i)
            k = 8*(i+x.bit_length()+16)
            n = (m*3**k).bit_length()
            if 100*m*3**k>95 << n:
                k += 1
                n = (m*3**k).bit_length()
            l = n-(k+7)-i
            X = code(x,i,k+7,k,l,-pow(m,-1,1 << l) % (1 << l))
            assert drop(X)==(n if y==1 else None)
            yes += int(y==1)
            no += int(y!=1)
    print("known-count confirmation, positive and negative",yes,no)


if __name__=="__main__":
    run()
