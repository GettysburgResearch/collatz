"""Integer certificate for the ordinary, shifted, and dilated test sums."""
def table(n):
    v, d = [1], 1
    for i in range(1,n+1):
        m, order = 3**i, 2*3**(i-1)
        u = [3*v[(2*y-1)//3 % len(v)] if y%3 == 2 else 0 for y in range(m)]
        w = [0]*m
        # 2w[y]-w[2y] = (2**order-1) u[y] on the unique unit cycle
        t = 0
        y = 1
        for _ in range(order):
            t = 2*t + u[y]
            y = 2*y%m
        assert y == 1
        c = (1 << order) - 1
        for _ in range(order):
            w[y] = t
            t = 2*t-c*u[y]
            y = 2*y%m
        assert t == w[1] and y == 1
        assert all(2*w[y] - w[2*y%m] == c*u[y] for y in range(m))
        v,d = w,d*c
        assert min(v) == 0 and sum(v) == d*m
    return v,d

def interval(v,d,a,b):
    m=len(v)
    assert a%3
    k=10**9
    lower=sum(k*v[(a*x+b)%m]//(d*x*(3*x+1)) for x in range(1,2*m,2))
    # Open upper bound for tail is 1/(6m)
    return (lower,lower+m+(k+6*m-1)//(6*m))

if __name__=='__main__':
    v,d=table(8)
    for a,b in [(1,0),(1,5265),(5266,0)]:
        print(a,b,interval(v,d,a,b))
