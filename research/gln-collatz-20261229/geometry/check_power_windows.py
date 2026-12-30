"""Finite checks of Sections 1 and 2 of PowerWindows. Standard Python 3."""
from collections import Counter, defaultdict
from cmath import exp, pi
from math import ceil

def T(x):
    return x // 2 if x % 2 == 0 else (3*x+1) // 2

def odd_step(x):
    y, g = 3*x + 1, 0
    while y % 2 == 0:
        y //= 2
        g += 1
    return y, g

def data(p, t, r, n=1300):
    # All lags use the very same sampled targets. Include a fixed label.
    for i in range(n):
        if p == 2:
            past, gaps = hist[i]
            y = (past[-1]-1)//2
            word = tuple(gaps[len(gaps)-t:])
            a, z = sum(word)+1, past[-1-t]
        else:
            path = forward[i]
            y = path[0]
            word = tuple(x%2 for x in path[:t])
            a, z = sum(word), path[t]
        yield (i%3, word), y, z, a

def check_data(p, L, r):
    d = 2**max(0, r-2) if p == 2 else 2*3**(r-1)
    b = 3 if p == 2 else 2
    u = 5
    m = p**r
    table = [exp(2j*pi*a/m) for a in range(m)]
    D, B, frozen = [], [], []
    for t in range(L):
        groups = defaultdict(list)
        N = 0
        for key, y, z, a in data(p,t,r):
            groups[key].append((y,z,a))
            N += 1
        signal = cr = cp = 0
        M = [0.0]*d
        k = (u*pow(b,-t,m)) % m
        for group in groups.values():
            y0,z0,a0 = group[0]
            n = len(group)
            counts, lower = Counter(), Counter()
            signal_sum = 0j
            for y,z,a in group:
                assert a == a0
                assert (z-z0)%p**a == 0
                assert ((z-z0)//p**a * u - k*(y-y0)) % m == 0
                signal_sum += table[u*((z-z0)//p**a) % m]
                counts[y%m] += 1
                lower[y%(m//p)] += 1
            cr += sum(v*v for v in counts.values())/n
            cp += sum(v*v for v in lower.values())/n
            signal += abs(signal_sum)**2/n
            for j in range(d):
                a = u*pow(b,-j,m)
                M[j] += abs(sum(v*table[(y*a)%m] for y,v in counts.items()))**2/n
        D.append((p*cr-cp)/(p-1)/N)
        B.append(signal/N)
        frozen.append([v/N for v in M])
        assert abs(B[-1]-frozen[-1][t%d])<1e-10
        assert abs(sum(M)/N/d-D[-1])<1e-10
        if t:
            assert all(x<=y+1e-10 for x,y in zip(frozen[-2],frozen[-1]))
    for a in range(L):
        for z in range(a+1,L+1):
            n = z-a
            avg = sum(B[a:z])/n
            if n%d == 0:
                assert D[a]-1e-10 <= avg <= D[z-1]+1e-10
            assert abs(avg - sum(D[a:z])/n) <= 2*d/n + 1e-10
            assert avg <= (ceil(n/d)*d/n)*D[z-1]+1e-10
    print('p, r, d, mean B, mean D:',p,r,d,round(sum(B)/L,6),round(sum(D)/L,6))

if __name__ == '__main__':
    hist,forward = [],[]
    for i in range(1300):
        # Many small targets from one predecessor ball, with nonuniform multiplicities.
        path, gaps = [pow(13,8)+2*i], []
        trajectory = [10000+i]
        for _ in range(24):
            y,g = odd_step(path[-1])
            path.append(y)
            gaps.append(g)
            trajectory.append(T(trajectory[-1]))
        hist.append((path,gaps))
        forward.append(trajectory)
    for p,R in [(2,6),(3,3)]:
        for r in range(1,R+1):
            check_data(p,25,r)
