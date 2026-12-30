"""Finite checks of reverse addresses and exterior digit removal in Erasure."""
from itertools import product

def parity(x,n):
    out=[]
    for _ in range(n):
        e=x&1
        out.append(e)
        x=(3**e*x+e)//2
    return tuple(out)

def addr(w,modulus,tail=0):
    y=tail
    for e in reversed(w):
        y=(e+3**e*y)*pow(2,-1,modulus)%modulus
    return y

def main():
    recovered=trits=ordinary=0
    for n in range(1,11):
        for w in product((0,1),repeat=n):
            q=sum(w)
            z=sum(2**(n-1-i)*3**sum(w[:i])*e for i,e in enumerate(w))
            assert 0<=z<=3**n-2**n
            for tail in (0,1,3**n-1,171):
                y=addr(w,3**n,tail)
                guess=(2**n*y-3**q*tail)%3**n
                assert guess==z
                assert parity(-guess*pow(3,-q,2**n)%(2**n),n)==w[::-1]
                recovered+=1
            for j in range(q):
                s=0
                while sum(w[:s])<j:
                    s+=1
                prev=sum(2**(n-1-i)*3**sum(w[:i])*e for i,e in enumerate(w[:s]))
                for u in range(1,q-j+1):
                    pred=prev//3**j+2**(n-s)*addr(w[s:],3**u)
                    assert pred%3**u==(z//3**j)%3**u
                    trits+=1
        for j in range(n):
            for x in range(2**j):
                answers={parity(x+(mid<<j)+(307<<n),n)[j:]
                         for mid in range(2**(n-j))}
                assert len(answers)==2**(n-j)
                ordinary+=len(answers)
    print(f"OK: {recovered} reconstructions, {trits} trit groups, {ordinary} ordinary digits cases")

if __name__=="__main__":
    main()
