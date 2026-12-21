"""Exact finite replays for ONE.md and the sampler's residue step."""
from itertools import product
from math import isqrt


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def actual(x, t):
    q = 0
    for _ in range(t):
        q += x & 1
        x = step(x)
    return q, x


def asks(x, t, q, y):
    if q is None:
        assert t <= x.bit_length()
        a = [i for i in range(t+1) if 3**i*x <= (y<<t) < 2*3**i*x]
        assert len(a) <= 1
        if not a:
            return None
        q, = a
    c = (y << t) - 3**q*x
    if q == 0:
        return [] if not c else None
    if not 1 <= q <= t or c <= 0 or c%3 == 0:
        return None
    return [(c,q)]+[(3*c+(1<<a),q+1) for a in range(t,c.bit_length())]


def valid(c, p):
    if c%3 == 0:
        return False
    for i in range(p-1,-1,-1):
        if c <= 0:
            return False
        c //= c & -c
        c -= 3**i
    return c == 0


def pack(tests):
    if tests is None:
        return 1
    if not tests:
        return 2
    P = sum(q for _,q in tests)
    B = 3+2*P+max(c.bit_length() for c,_ in tests)
    K = (P+2)*(B+2)+B+2*P+10
    num = 0
    for i,(c,q) in enumerate(tests):
        num = num*3**q + (c << (i*K))
    start = 4*(len(tests)*K+P+10)
    for r in range(start,start+5):
        u = 3**(r+P)
        J = u.bit_length()
        if 14*(1<<J) <= 20*u <= 19*(1<<J):
            break
    else:
        raise AssertionError
    M = 1 << (J-r)
    w = ((3**P-num)*pow(u,-1,M)) % M or M
    X = ((w+M)<<r)-1
    assert X.bit_length() == J+1
    return X


def G(x):
    y = x
    for _ in range(x.bit_length()):
        y = step(y)
        if y < x:
            return True
    return False


def endpoints():
    total = full = decoys = maxlen = 0
    for x in range(1,33):
        for t in range(1,6):
            q0,y0 = actual(x,t)
            for q in list(range(t+1))+([None] if t<=x.bit_length() else []):
                for y in sorted({1,2,4,7,8,11,y0,y0+1,3*y0+1}):
                    tests = asks(x,t,q,y)
                    ok = y==y0 and q in (None,q0)
                    assert (tests is not None and all(valid(*p) for p in tests)) == ok
                    total += 1
                    decoy = tests and not ok and valid(*tests[0])
                    decoys += bool(decoy)
                    if (t<=2 and x<=9 and tests is not None and len(tests)<=3) or (
                            decoy and full<25 and len(tests)<=5):
                        X = pack(tests)
                        assert G(X) == ok
                        full += 1
                        maxlen = max(maxlen,X.bit_length())
    for t in product([(1,1),(2,1),(5,1),(5,2),(7,2)], repeat=2):
        X = pack(t)
        assert G(X) == all(valid(*v) for v in t)
        full += 1
        maxlen = max(maxlen,X.bit_length())
    # (2,1) has endpoint 1 with count 0. The spurious proposal
    # (count 1, endpoint 4) passes the first representation alone.
    fake = asks(2,1,1,4)
    assert G(pack(fake[:1])) and not G(pack(fake))
    live = asks(7,2,None,17)
    assert live and G(pack(live)) and not G(pack(live+fake))
    print(total, "endpoint comparisons,", decoys, "first-test decoys,",
          full+4, "ordinary launches, loop max bits", maxlen, flush=True)


def sampler(N,k):
    B = 1<<k
    def good(p):
        for j,u in product(range(N-k+1),range(2*N+1)):
            M = 1 << (j+k)
            d = (pow(p,-1,M) * 3**u)%M
            for b in range(1,B):
                if min((b*d)%M,(-b*d)%M)*p < B**2*M:
                    return False
        return True
    p = next(p for p in range(3,1000000,2)
             if all(p%i for i in range(3,isqrt(p)+1,2)) and good(p))
    # Exhaust every possible translated interval by a rolling window.
    w = 0
    for j,u in product(range(N-k+1),range(2*N+1)):
        M = 1<<(j+k)
        d = (pow(p,-1,M) * 3**u)%M
        hist = [p//M]*M
        for i in range(p%M):
            hist[i*d%M] += 1
        s = sum(hist[:1<<j])
        for i in range(M):
            w = max(w,s)
            s += hist[(i+(1<<j))%M]-hist[i]
        assert w*B <= 5*p
    print("window test",N,k,"prime",p,"worst occupancy",w,"out of",p)


if __name__ == "__main__":
    endpoints()
    sampler(8,3)
    sampler(10,4)
