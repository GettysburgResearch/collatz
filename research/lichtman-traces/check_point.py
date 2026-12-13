"""Exhaust the one-point experiment for small binary fields, then check actual trajectories."""
from math import gcd


def field(k):
    n = 2**k - 1
    for f in range(2**k+1, 2**(k+1), 2):
        z = 1
        powers = []
        for _ in range(n):
            powers.append(z)
            z <<= 1
            if z > n:
                z ^= f
            if z == 1:
                break
        if len(powers) == n and z == 1:
            assert len(set(powers)) == n
            break
    else:
        raise ValueError(k)
    traces = []
    for u in range(n):
        s = 0
        for j in range(k):
            s ^= powers[(u << j) % n]
        assert s in (0,1)
        traces.append(s)
    assert sum(traces) == (n+1)//2
    matches = {1<<j for j in range(k)}
    counts = []
    for u in range(n):
        d = sum(t ^ traces[(j*u) % n] for j,t in enumerate(traces))
        if u in matches:
            assert d == 0
        else:
            assert d * (6 if gcd(u,n) == 1 else 4) >= n+1
        counts.append(d)
    return counts


def visits(k, distance):
    h = (k-3)//4
    m = 2**k-1
    checked = 0
    for x in range(1,1601):
        u = x
        total = q = 0
        for n in range(1,101):
            total += distance[u % m]
            q += u % 2
            u = (3*u+1)//2 if u % 2 else u//2
            assert 6*(h+2)*total >= (m+1)*h*(2*q-n-3)
            checked += 1
    return checked


if __name__ == "__main__":
    samples = tested = 0
    for k in range(2,11):
        distance = field(k)
        tested += len(distance)
        if k >= 7:
            samples += visits(k, distance)
    print("Nonzero input exponent residue classes", tested, "orbit prefixes", samples)
