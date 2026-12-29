"""Small exact checks for Discount.md. No inference from finite to infinite."""
def T(n):
    return (3*n+1)//2 if n%2 else n//2

def hit(n, target):
    for i in range(target+1):
        if n==1: return i
        n=T(n)
    return None

def launch(q,k,r):
    return ((2**k+r+1)<<q)-1

def check():
    if not __debug__:raise SystemExit("Enable Python assertions")
    count=0
    for q in range(1,9):
        m=(3**q).bit_length()
        P=2*3**(q-1)
        for k in range(15):
            H=q+k+m
            times=[hit(launch(q,k,r),H) for r in range(1<<k)]
            count+=len(times)
            assert all(t in (None,H) for t in times)
            assert times.count(H)==int((k+m)%P==P//2)
    print("Exhaustive first-hit checks",count)
    for q in range(1,10):
        m=(3**q).bit_length()
        P=2*3**(q-1)
        k=(P//2-m)%P+P
        r=(pow(3**q,-1,1<<k)-1)%(1<<k)
        assert hit(launch(q,k,r),q+k+m)==q+k+m
        print("q, P, k, first hit", q,P,k,q+k+m)

if __name__=='__main__':check()
