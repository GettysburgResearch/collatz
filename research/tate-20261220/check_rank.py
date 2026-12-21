"""Exact small replays for POSTERIOR, MASKS, SLICES and the original note."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import log, sqrt


def require(ok):
    if not ok:
        raise ArithmeticError("finite rank replay failed")


def miss(u, n):
    # Rational odd steps, then the positive integer shortcut.
    d = 3**n
    x = u if u % 2 else u + d
    for _ in range(n):
        d //= 3
        x += d
        x //= x & -x
    for _ in range(n):
        if x == 1:
            return 0
        x = x // 2 if x % 2 == 0 else (3*x+1)//2
    return int(x != 1)


def profiles(k):
    m, q = 3**(2*k), 3**k
    N = m//3
    U = [u for u in range(m) if u % 3]
    F = {u: miss(u, 2*k) for u in U}
    dis = [sum(F[u] != F[u*h % m] for u in U)
           for h in (pow(4, i, m) for i in range(N))]
    g = [Fraction(sum(dis[z*r % N] for r in range(N)), N*len(U))
         for z in range(N)]
    require(g[0] == 0)
    for b in range(1, 2*k):
        D = 3**b
        c = Counter(u % D for u in U if F[u])
        G = Fraction(2*sum(a*(m//D-a) for a in c.values()), len(U)*(m//D))
        require(min(g[z] for z in range(N) if z % D) == G)
        require(all(g[z] == G for z in range(D//3, N, D//3) if z % D))
        # Disclose only b-1 trits. Use a lift of the residue sum.
        h = D//3
        require(max(g[z] - g[z % h] for z in range(N)) == G)
    val = min(g[z] for z in range(N) if z % q)
    require(val == [None, Fraction(4, 9), Fraction(94, 243), Fraction(1438, 6561)][k])
    print("rank", k, len(U), sum(F.values()), val)


def posterior():
    # Enumerate all transcript laws for non-identical noisy channels.
    N, d = 9, 4
    # Y_i is binary, P(1|x) is an integer divided by 4.
    channels = [[(i*x*x+3*x+i) % 5 for x in range(N)] for i in range(1, d+1)]
    rows = []
    for z in range(N):
        law = [0]*(1 << d)
        for xs in product(range(N), repeat=d-1):
            a = xs + ((z-sum(xs)) % N,)
            mass = [1]
            for ch, x in zip(channels, a):
                num = ch[x]
                mass = [v*p for v in mass for p in (4-num, num)]
            law = [p+b for p, b in zip(law, mass)]
        require(sum(law) == N**(d-1)*4**d)
        rows.append([v/sum(law) for v in law])
    dist = [max(sum((sqrt(v)-sqrt(w))**2 for v, w in zip(rows[z], rows[(z+h) % N]))
                for z in range(N)) for h in range(N)]
    loss = []
    for ch in channels[1:-1]:
        weights = [Fraction() for _ in range(N)]
        for nums in (ch, [4-v for v in ch]):
            for x, y in product(range(N), repeat=2):
                weights[(x-y) % N] += Fraction(nums[x]*nums[y], 4*N*sum(nums))
        require(sum(weights) == 1)
        for q in (3, 9):
            require(sum(weights[::q]) <= Fraction(2, q))
        loss.append(sum(w*v for w, v in zip(weights, dist)))
    require(min(loss) <= 2*log(2)/(d-2))
    print("posterior", len(rows), "laws, shifts and collision checks")


def masks():
    # F_2^2 affine plane, at v=0. Partition into the three other points.
    # Each pair (line mask, other point mask) gives one full row.
    N = 3
    for x, j in product(range(N), repeat=2):
        counts = Counter()
        for b in product(range(N), repeat=6):
            tests = []
            for i in range(3):
                r, t = b[2*i:2*i+2]
                row = ((x+i+r) % N, (t-i) % N, (-j-r-t) % N)
                require(sum(row) % N == (x-j) % N)
                tests.append(row)
            counts[tuple(tests)] += 1
        require(len(counts) == N**6 and max(counts.values()) == 1)
    print("masks", N**8, "comparisons")


def slices():
    # Use a uniform table for q=9 on the 3 by 3 grid.
    n, d = 9, 2
    for a, b in product(range(n), repeat=2):
        def send(x, j):
            return {(u, v): (16*d*((3*u+v)*x % n))//n
                    for u, v in product(range(3), repeat=2) if j in (u, v)}
        rejects = 0
        for u, v in product(range(3), repeat=2):
            h = (send(a, u)[u, v] + send(b, v)[u, v]) % (16*d)
            rejects += min(h, 16*d-h) > 2*d
        require(rejects >= 3 if (a+b) % n else rejects == 0)
    print("slices", n*n, "input pairs")


if __name__ == "__main__":
    for k in range(1, 4):
        profiles(k)
    posterior()
    masks()
    slices()
