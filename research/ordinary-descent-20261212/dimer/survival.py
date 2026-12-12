from collections import Counter
from fractions import Fraction as F

from lengths import first

def optimize(K, span=64):
    # overcount possible V-start paths of bit length k.
    costs=Counter()
    for k in range(K+1,K+span+1):
        paths=Counter({(3,2):1})
        for i in range(3,k+3):
            for j in range((i+1)//2,2*i//3+1):
                n=paths[i,j]
                if not n or (3**j << max(0,k-i))<=2**K:continue
                if i>=k:
                    costs[k,j]+=n
                else:
                    paths[i+2,j+1]+=n
                    paths[i+3,j+2]+=n
    # x>=2^(K+span), y>=x/c forces 3^j>x/c so j>=J0
    best=None
    for c in range(5,33):
        price=sum((n<<(K+span+1-k)) for (k,j),n in costs.items() if c*3**j>2**(k-1))
        j0=1
        while c*3**j0<=2**(K+span):
            j0+=1
        cost=(F(price,2**(K+span))+F(8,2**j0))*c/(c-4)/9
        if not best or cost<best[0]:
            best=cost,c
    return best
if __name__=='__main__':
 import sys
 for K in map(int,sys.argv[1:]):
    value,c=optimize(K)
    print(K,c,value,first(value))
