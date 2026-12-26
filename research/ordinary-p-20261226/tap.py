"""Rule 110 encoder and direct checks of the single delayed correction."""
from functools import lru_cache
from itertools import product
from random import Random

B, M = 1 << 17, 3**8
A, P, Y0 = (26642, 26399), (0, -12, -13), 1334


def ca(a, b, c):
    return (110 >> (4*a+2*b+c)) & 1


def trace(x, k=17):
    w = []
    for _ in range(k):
        w.append(x % 2)
        x = (3*x+1)//2 if x % 2 else x//2
    return x, w


def tables():
    rows = []
    for c, s in product(range(2), range(3)):
        y, w = trace(A[c]+P[s])
        assert sum(w) == 8 and y == Y0+P[c*(1+(s != 0))]
        assert all(2*3**sum(w[j:]) <= 3*(1 << (17-j)) for j in range(18))
        rows.append(w)
    marker = trace(9, 5)[1]
    assert marker == [1, 0, 1, 1, 1]
    for i, w in enumerate(rows):
        for v in rows:
            hits = [j for j in range(17) if (w+v)[j:j+5] == marker]
            assert hits == ([1] if i in (0, 5) else [])
    for a,b,c in product(range(2),repeat=3):
        s = b*(1+a)
        assert int((c,s) in [(0,0),(1,2)]) == 1-ca(a,b,c)
    print("six rows and all 36 seams verified")


@lru_cache(None)
def endings():
    sets = [set(), set()]
    for x in range(B):
        y, w = trace(x, 16)
        m = 1
        small = False
        large = True
        for j, b in enumerate(w, 1):
            m *= 3**b
            small |= 21*m < 1 << j
            large &= 17*m > 1 << j
        if y % 2 and small:
            sets[1].add(x)
        if y % 2 == 0 and large:
            sets[0].add(x)
    return sorted(set.intersection(*[{(x-p-243*(1-b)) % B for x in sets[b]}
                                      for b in (0,1) for p in P]))


@lru_cache(None)
def parameters(L, scaled=False):
    assert L >= 3 and L % 2 == 1
    J = L*(L+1)//2-1
    H = 3**(8*L-6) if scaled else 1
    z = 17*J+18
    C = (1 << (17*L-2)) if scaled else (1 << (17*L-2))*pow(3, 6-8*L, 1 << z) % (1 << z)
    for r in range(8*L**3, 8*L**3 + 36):
        a = r+8*J
        v = 3**a
        for h in (v.bit_length()-6, v.bit_length()-5):
            if 35 << h <= 2*v <= 41 << h and H*pow(3,-a,B)%B not in (1053,130019):
                N = h+16
                u = h-r-17*J
                assert u >= 2
                return J,H,C,r,a,N,u
    raise AssertionError("clock")


def encode(data, scaled=False):
    L = len(data)
    J,H,C,r,a,N,u = parameters(L,scaled)
    mod = 1 << (17*J+18)
    rho = B * pow(M, -1, mod) % mod
    tape = 0
    for j in reversed(range(J)):
        c = data[j] if j < L else 1
        tape = (A[c]+rho*(tape-Y0)) % mod
    top = 1 << (N+1)
    seed = H*((((tape << u)+1)*pow(3, -r, top))*(1 << r)-1) % top
    unit = H*pow(3, -a, B) % B
    for y in endings():
        x = (seed + ((unit*y) << (N-16))) % top
        if x.bit_length() == N:
            return x
    raise AssertionError("length")


def check(data, scaled=False, long_prefix=False):
    L = len(data)
    X = encode(data,scaled)
    J,H,C,r,a,N,u = parameters(L,scaled)
    assert X.bit_length() == N
    # Direct iteration, or an exact skip for the initial run on long launches.
    x = X
    if long_prefix:
        assert (x+H) % (1 << r) == 0
        x = (x+H)//(1 << r)*3**r-H
        assert x % (1 << u) == 0
        x >>= u
        assert x > X
    else:
        for j in range(r+u):
            assert x%32 != (9*H)%32 and x%2 == int(j<r)
            x = (3*x+H)//2 if x%2 else x//2
            assert x > X
    if not scaled:
        # Same encoded integer, same deadline, ordinary T throughout.
        ordinary = x
        first_drop = None
        for t in range(17*J+16):
            ordinary = (3*ordinary+1)//2 if ordinary%2 else ordinary//2
            if ordinary < X and first_drop is None:
                first_drop = t+1
        assert ordinary%2 == 1 and first_drop is not None and first_drop > 17*J
    row = list(data)
    for _ in range((L-1)//2):
        row = [ca(*row[i:i+3]) for i in range(len(row)-2)]
    answer, drop = row[0], False
    track = list(data)
    for j in range(J+1):
        c = track[j]
        b = track[j-1] if j else 0
        v = track[j-2] if j>1 else 0
        if j<J:
            assert x % B == (H*(A[c]+P[b*(1+v)])) % B
            track.append(ca(v,b,c))
        for d in range(17 if j<J else 16):
            assert N-18 <= x.bit_length() <= N+17*J+30
            trigger = x%32 == 9*H%32
            if j<J and 17*(J-j)-d >= 5:
                assert trigger == (d==1 and not ca(v,b,c))
            x = ((3*x+H)//2 if x%2 else x//2) + C*trigger
            drop |= x<X
            if j<J:
                assert not drop
    assert c == answer and x%2 == answer and drop == answer
    return answer,N


if __name__ == "__main__":
    assert __debug__
    tables()
    print("endings",len(endings()))
    rng = Random(110)
    for scaled in [False,True]:
        for t in range(1,7):
            L = 2*t+1
            cases = product((0,1),repeat=L) if t<=2 else [
                [rng.randrange(2) for _ in range(L)] for _ in range(4)]
            scores = [check(list(data),scaled,t>2) for data in cases]
            print("scaled",scaled,"time",t,"length",scores[0][1],
                  "passed",len(scores),"yes",sum(a for a,n in scores), flush=True)
