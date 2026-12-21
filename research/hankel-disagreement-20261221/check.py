"""Finite checks for COPY, DECIMATE and PRESSURE. No asymptotic conclusion."""
from __future__ import annotations
from collections import Counter
from fractions import Fraction
from itertools import product


def step(x):
    return (3*x+1)//2 if x%2 else x//2


def label(x, kind):
    seen = set()
    while x not in seen:
        if kind == "visit5" and x == 5:
            return 1
        if kind == "exit" and x > 4096:
            return 1
        seen.add(x)
        x = step(x)
    return 0


def rank(rows, prime):
    # Incremental elimination over F_p.
    pivots = {}
    for v in rows:
        for j in range(len(v)):
            if not v[j]:
                continue
            if j not in pivots:
                inv = pow(v[j], -1, prime)
                pivots[j] = [(a*inv) % prime for a in v]
                break
            v = [(a - v[j]*b) % prime for a,b in zip(v,pivots[j])]
        if len(pivots) == len(v):
            return len(v)
    return len(pivots)


def decimate():
    cases = Counter()
    for kind in ("visit5", "exit"):
        for d in (1, 2, 3, 4, 7, 8, 15):
            A = 8**d.bit_length()
            for y in range(8, 65):
                if label(y, kind) == label(y+1, kind):
                    continue
                if kind == "exit" and 2*A*(y+2) > 4096:
                    continue
                # All necessary identities hold below the cap in the exit test.
                s = [label(x, kind) for x in range(A*y-d, A*(y+1)+d+1)]
                for p in (2, 3, 5, 7, 17):
                    r = rank(([1]+s[i:i+d+1] for i in range(A+d+1)), p)
                    assert r == d+2, (kind, d, y, p)
                    cases[kind] += 1
                if cases[kind] % 15 == 0:
                    break
    assert all(cases[kind] > 0 for kind in ("exit", "visit5"))
    return cases


def local_identities():
    # Test data satisfying only the two dilation identities.
    # For d=1 a block of length 8 has one internal constraint with
    # different endpoints. Check every free assignment and left neighbor.
    count = 0
    for middle in product(range(2), repeat=6):
        seq = [0,*middle[:4],middle[3],*middle[4:],1]
        assert len(seq) == 9 and seq[4] == seq[5]
        for left,right in product(range(2), repeat=2):
            s = [left]+seq+[right]
            for p in (2,3,5):
                assert rank(([1]+s[i:i+2] for i in range(10)), p) == 3
                count += 1
    return count


def gram_and_copy():
    checked = 0
    for k in (9, 10, 11):
        X = 2**k
        N = X//32
        for kind in ("visit5", "exit"):
            f = [label(x, kind) for x in range(X,2*X+N)]
            for w in (2, 3, 7, 16, 23):
                direct = sum((f[i+j]-f[i+j-j%w])**2
                             for i in range(X) for j in range(N))
                byshift = 0
                for d in range(w):
                    prefix = [0]
                    for i in range(len(f)-d):
                        prefix.append(prefix[-1]+abs(f[i+d]-f[i]))
                    for a in range(0, N-d, w):
                        byshift += prefix[X+a]-prefix[a]
                assert direct == byshift
                checked += 1
            for b in ([1,-1], [1,-2,1], [1,2,-3,5,-5]):
                lhs = sum(sum(c*f[x+i] for i,c in enumerate(b))**2
                          for x in range(X))
                rhs = sum(-b[i]*b[j]*sum(abs(f[x+i]-f[x+j]) for x in range(X))
                          for i in range(len(b)) for j in range(i))
                assert lhs == rhs
                checked += 1
    return checked


def constants():
    q = [0]
    for m in range(1,16):
        q = [q[x % len(q)] + (iterate(x,m-1) % 2) for x in range(2**m)]
        assert len(set(q)) == m+1
        now = [Fraction(sum(abs(a-q[(u+d) % len(q)]) for u,a in enumerate(q)),
                        len(q)) for d in range(1,16)]
        if m > 1:
            assert all(x <= y for x,y in zip(prev,now))
        prev = now
    return sum(now)


def iterate(x,t):
    for _ in range(t):
        x = step(x)
    return x


def clearance():
    worst = (0, 0)
    for n in range(1,257):
        x = n
        for t in range(81):
            if x <= 2:
                worst = max(worst,(t,n))
                break
            x = step(x)
        else:
            raise AssertionError(n)
    assert worst[0] == 80
    return worst


if __name__ == "__main__":
    print("Last clearance (time, largest start) through 256", clearance())
    print("Gram and copy equalities", gram_and_copy())
    print("Local rank checks", local_identities())
    print("Rank checks on orbit labels", dict(decimate()))
    print("Sum of 15 binary moments at depth 15", constants())
