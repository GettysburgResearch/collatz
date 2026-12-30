"""Integral partition DP on finite instances of Cascade, with rational slopes."""
from itertools import combinations

def construct(N,k,H):
    row=[k]
    for _ in range(H):
        nxt=[]
        for x in row:
            if 0<x<N:
                nxt.extend([x,x+1,x-1,x])
            else:
                nxt.extend([x]*4)
        assert sum(nxt)==4*sum(row)
        assert all(abs(x-y)<=2 for x,y in zip(nxt,nxt[1:]))
        row=nxt
    assert sum(0<x<N for x in row)*H<=2*N*N*len(row)
    return [int(x==N) for x in row]

def solve(mask,am,bm,den):
    # C multiplied by den, with slopes -am and bm. Prefix A at fractional cuts.
    m=len(mask)
    A=[0]
    C=[0]
    for z in mask:
        A.append(A[-1]+z)
        C.append(C[-1]+(bm if z else -am))
    least=[0]+[den*m]*(m)
    for s in range(m):
        w=0
        for u in range(s+1,m+1):
            w=max(w,C[u]-C[s])
            assert 0<=w<=bm*(u-s)
            t,rem=divmod(w,den)
            cost=(A[s+t]-A[s])*den+rem*mask[s+t]
            least[u]=min(least[u],least[s]+cost)
    return least[-1]

def brute(mask,am,bm,den):
    # Expand each date into den equal portions; enumerate all sets of integral cuts.
    m=len(mask)
    best=m*den
    for pattern in range(1<<(m-1)):
        s=score=0
        for j in range(m):
            if j==m-1 or pattern>>j&1:
                level=peak=0
                expanded=[]
                for b in mask[s:j+1]:
                    level+=bm if b else -am
                    peak=max(peak,level)
                    expanded.extend([b]*den)
                score+=sum(expanded[:peak])
                s=j+1
        best=min(best,score)
    return best

def main():
    for bits in range(2**7):
        mask=[bits>>j&1 for j in range(7)]
        assert brute(mask,3,2,5)==solve(mask,3,2,5)
    for N,k,H in [(3,2,4),(5,4,5),(7,6,5)]:
        mask=construct(N,k,H)
        value=solve(mask,3,2,5)
        assert 0<=value<=2*sum(mask)
        print(f"grid {N}, initial {k}, cells {len(mask)}, active {sum(mask)}, optimum {value}/5")
    count=0
    for R in range(3,15):
        k=(53*R+50)//100
        for indices in combinations(range(R),k):
            errors=[(R*sum(i<j for i in indices)-k*j) for j in range(R+1)]
            if max(map(abs,errors))**3>R**5:
                continue
            D=sum(2**j*3**(k-i-1) for i,j in enumerate(indices))
            residue=-pow(3,-k,2**R)*D%(2**R)
            for j in range(R):
                assert residue%2==int(j in indices)
                residue=(3**(residue%2)*residue+residue%2)//2
            count+=1
    print(f"OK: 128 exhaustive cut comparisons and {count} leaf words")

if __name__=="__main__":
    main()
