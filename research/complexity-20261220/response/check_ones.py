"""Check the two comparison words in ONES on finite positive launches."""
from fractions import Fraction
from check_kernel import walk


def edges():
    assert [walk(-6,j)[1] for j in range(6)]==[-6,-3,-4,-2,-1,-1]
    assert [walk(-5,j)[1] for j in range(4)]==[-5,-7,-10,-5]
    for k in (5,8,12,15):
        h=k
        diff=0
        for u in range(1<<(h+1)):
            positive=[]
            for b in (-6,-5):
                a,r=walk(b,k)
                assert a==(k-3 if b==-6 else (2*k+2)//3)
                x=((1+u)<<k)+b
                assert x>0
                positive.append(x)
                assert walk(x,k)==(a,r+3**a*(1+u))
                assert (walk(x,k+h)[1]&1)==(walk(r+3**a*((1+u)%(2<<(h))),h)[1]&1)
            x,y=positive
            assert x^y==1
            diff+=(walk(x,k+h)[1]^walk(y,k+h)[1])&1
        print("Exact edge",k,Fraction(diff,2<<(h)))


def check_words():
    tests=0
    for n in range(3,11):
        k=5*n
        for delta in (1,2):
            r=(1<<(k-n))-delta
            for i in range((n+2)//3,(2*n+2)//3):
                bad=0
                for X in range(1<<n):
                    y=(delta<<n)-X
                    x=(r<<n)+X
                    assert x==(1<<k)-y
                    if delta==2:
                        assert x==((1<<k)-1)^((1<<n)+((1<<n)-1-X))
                    bad+=int((delta<<n)-(X^(1<<i))!=(y^(1<<i)))
                    a,z=walk(-y,k)
                    assert walk(x,k)==(a,z+3**a)
                    tests+=1
                assert bad==1<<(n-i)
    print("Reflection cases",tests)


if __name__=="__main__":
    edges()
    check_words()
