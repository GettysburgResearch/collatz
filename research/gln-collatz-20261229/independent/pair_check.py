"""Checks of the identities and the two edge slopes in Pair.md."""
from contact_check import plus, vector, multiply, sign


def odd_tree(levels):
    previous={1}
    for level in range(1,levels+1):
        even={2*x for x in previous}
        odd=set()
        todo=list(even)
        while todo:
            x=todo.pop()
            if x%3==1:
                y=(2*x+1)//3
                assert y%2 and y>1 and y not in odd
                odd.add(y)
                todo.append(y)
        assert max(even)==1<<level
        if level%2:
            assert max(odd,default=0)*3<=3*(1<<(level-1))+1
        else:
            assert max(odd)*3==(1<<(level+1))+1
        previous=even|odd
        if level<=8 or level%4==0:
            print(level,len(previous),max(even),max(odd,default=0))


def signs(n):
    seq=[0]+[sign(x) for x in range(1,8*n+9)]
    v=seq[1::2]
    for j in range(n):
        assert v[4*j]==v[3*j] and v[4*j+2]==v[j] and v[2*j+1]==-v[3*j+2]
    for j in range(n):
        x=(j%2==0 and (j//2)%3==2) * seq[j//2]
        y=seq[(j-1)//3] if j%3==1 and (j-1)//3%2 else 0
        assert x==-y
    return seq[:n]


def pair_orders(seq,dmax):
    """Maximum capped order of nonzero P(z,F,F(z^2)), total degree <=d."""
    n=len(seq)
    mask=(1<<n)-1
    pivots={}
    f=vector(seq)
    g=vector([seq[j//2] if j%2==0 else 0 for j in range(n)])
    products={(0,0):(1,0)}
    for d in range(dmax+1):
        for i in range(d+1):
            j=d-i
            if i:products[i,j]=multiply(f,products[i-1,j],n)
            elif j:products[i,j]=multiply(g,products[i,j-1],n)
        for (i,j),(a,b) in products.items():
            x,y=(a<<(d-i-j))&mask,(b<<(d-i-j))&mask
            while x|y:
                low=(x|y)&-(x|y)
                if y&low:x,y=y,x
                if low not in pivots:
                    pivots[low]=(x,y)
                    break
                pos,neg=pivots[low]
                x,y=plus((x,y),(neg,pos))
            else:
                print(d,'dependent at precision cap',n)
                return
        assert len(pivots)==(d+1)*(d+2)*(d+3)//6
        print(d,len(pivots),max(pivots).bit_length()-1)


if __name__=="__main__":
    if not __debug__:raise SystemExit("Enable assertions")
    print("j, negative tree size, even degree, odd degree or zero")
    odd_tree(24)
    print("total degree, number of terms, max ord P(z,F,F(z^2)) for first-hit sign")
    pair_orders(signs(2048),21)
