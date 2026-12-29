"""Independent finite modular replay of Ternary.md, using only recursion (2)."""
from collections import Counter

def levels(depth,precision):
    previous=[1]
    modulus=3**(precision+depth*(depth-1)//2)
    yield previous
    for n in range(1,depth+1):
        size=3**n
        length=2*size//3
        ring=modulus*3
        nodes=[1]
        for _ in range(1,length):nodes.append(nodes[-1]*2%size)
        assert len(set(nodes))==length and nodes[-1]*2%size==1
        source=[previous[(2*y-1)//3%(size//3)] if y%3==2 else 0 for y in nodes]
        u=0
        inv=pow(2,-1,ring)
        for value in reversed(source):u=((u+3*value)*inv)%ring
        # h_n(1) = 2^(-length) h_n(1) + u.
        v=(1-pow(2,-length,ring))%ring
        assert v%size==0 and (v//size)%3!=0 and u%size==0
        modulus=ring//size
        cur=u//size*pow(v//size,-1,modulus)%modulus
        table=[0]*size
        for y,z in zip(nodes,source):
            table[y]=cur
            cur=(2*cur-3*z)%modulus
        assert cur==table[1]
        previous=table
        yield table

def leading(n,y):
    if y%3==0:return 0
    def score(u):
        s=0
        for j in range(1,n):
            if u%3:break
            s+=-1 if j==n-1 else 1
            u//=3
        return s
    return (-1)**n*(score(y+1)-score(2*y+1))%3

def test(depth=10):
    if not __debug__:raise SystemExit("Enable assertions")
    total=0
    for n,table in enumerate(levels(depth,depth+4)):
        if n>=2:
            A=3**(n-2)
            counts=Counter()
            for y,value in enumerate(table):
                delta=value-previous[y%(3*A)]
                assert delta%A==0
                assert delta//A%3==leading(n,y)
                counts[delta//A%3]+=1
                total+=1
            assert counts[1]>0 and counts[2]>0
            print("depth",n,"trit counts",[counts[z] for z in range(3)])
            for y in range(A):
                if (y+1)%A and (2*y+1)%A:
                    diff=table[y+2*A]-2*table[y+A]+table[y]
                    assert diff%A==0 and diff//A%3==-leading(n-1,y)%3
        previous=table
    print("Checked entries of (1)",total)
    for m in range(depth-1):
        A=3**m
        exponents={}
        u=1
        for j in range(9*A):
            exponents[u]=j
            u=u*4%(27*A)
        assert len(exponents)==9*A
        sums=[[0,0] for _ in range(m+1)]
        for r in range(A):
            for c in (1,2):
                j=exponents[(1+3*c*pow(4,r,27*A))%(27*A)]
                assert j%(3*A)
                for l in range(m+1):
                    if (2*r+1)%3**l:break
                    sums[l][c-1]+=j//(3*A)
        for l,(x,y) in enumerate(sums):
            expected=(0,2) if l==m else (1,2) if l==0 else (0,0)
            assert (x%3,y%3)==expected
    print("Checked all carry sums through m =",depth-2)

if __name__=='__main__':test()
