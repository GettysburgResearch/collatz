"""Independent raw-clock tests for the Mersenne sibling construction."""
def advance(n, t):
    odd = 0
    for _ in range(t):
        odd += n & 1
        n = (3*n + 1)//2 if n & 1 else n//2
    return n, odd

def main():
    pointwise = 0
    for u in range(1,130,2):
        for k in range(2,65):
            if pow(3,k,4)*u % 4 != 1:
                continue
            x = (u << k) - 1
            assert advance(x,k+2) == advance(x-1,k+2) == ((3**k*u-1)//4,k)
            pointwise += 1
    replay = 0
    positive = 0
    for u in (1,3,5,31):
        for k in range(5,90):
            x = (u << k)-1
            for s in range(1,5):
                v = 3**(k-s)*u-1
                small = x - (2**s-1)
                assert advance(small,k)==(v,k-s)
                assert advance(x,k)==(3**s*v+3**s-1,k)
                lo,grade = advance(v,64)
                hi,top_grade = advance(3**s*v+3**s-1,64)
                success = lo==hi and grade==top_grade+s
                assert success==(advance(small,k+64)==advance(x,k+64))
                replay += 1
                positive += success
    for i in (13,14):
        assert all(advance(a,i)[0] in (1,2) for a in (7,6,4))
        assert all(advance(7,i)!=advance(a,i) for a in (6,4))
    print('pointwise matches',pointwise,'tower pairs',replay,'successful examples',positive)
    print('7,6,4 at times 13 and 14',[[advance(a,i) for a in (7,6,4)] for i in (13,14)])

if __name__=='__main__':
    main()
