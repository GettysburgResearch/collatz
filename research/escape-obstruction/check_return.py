"""Verify exact prefix returns in Return, with full ordinary iteration for short rows."""
from itertools import combinations

def step(x):
    return (3*x+1)//2 if x%2 else x//2

def main():
    total=direct=0
    cases=[
        (5,4,156,243),
        (6,4,156,243),
        (9,8,26232,41553),
        (10,8,306168,483327),
        (10,9,824823,1305639),
        (11,8,306168,483327),
        (11,9,824823,1305639),
        (12,8,306168,483327),
        (13,12,9566196,15057495),
    ]
    for length,q,r,m in cases:
        mod=3**q
        j=pow(2,-r,mod)
        assert 3*mod<=5*j<=4*mod and j%(2**length)==0
        assert m>r+length and pow(2,-m,mod)==mod-1
        assert pow(3,r+q,2**length)==1
        before=total
        for ones in combinations(range(length),q):
            b=sum(2**i*3**(q-h-1) for h,i in enumerate(ones))
            if not 4*mod<4*b<5*mod:
                continue
            a=j+mod-b
            assert 0<a<mod
            assert (pow(2,m,mod)*a-pow(2,m-r,mod)-b)%mod==0
            xlow=(-b*pow(mod,-1,2**length))%(2**length)
            ylow=(pow(3,r,2**length)*a-1)%(2**length)
            assert xlow==ylow
            total+=1
            if m>500:
                continue
            x=((a<<m)-(1<<(m-r))-b)//mod
            assert 0<x<2**m
            y=x
            for i in range(m+length):
                if i==m:
                    assert y==3**r*a-1
                bit=(i in ones) if i<length else ((i>=m-r) if i<m else (i-m in ones))
                assert y%2==int(bit)
                y=step(y)
            direct+=1
        assert total>before
    print(f"OK: {total} modular returns, including {direct} full trajectories")

if __name__=="__main__":
    main()
