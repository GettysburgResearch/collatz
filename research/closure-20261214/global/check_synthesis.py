"""Finite scale checks for SYNTHESIS.md. No asymptotic claims tested."""
from cmath import exp, pi
from math import gcd
from check_late_mask import itinerary


def e(u):
    return exp(2j * pi * u)


def finite_row(i, d):
    # Unnormalized discrete signs in the physical variable m.
    H = 4**d
    M = 3*2**(i+1)
    j = i+2*d
    P = 2**(j+1)
    assert M*H == 3*P
    terminal = [(-1)**itinerary(x, j)[2] for x in range(P)]
    samples = [(3*(m % 3 == 0)-1)*terminal[(m*pow(3**d, -1, P)) % P]
               for m in range(3*P)]
    prefix = [0]
    for value in samples:
        prefix.append(prefix[-1]+value)
    # The resulting periodic piecewise-linear primitive has these
    # unnormalized slopes. Parent mass is the sum of the child masses.
    assert prefix[-1] == 0
    c = []
    for a in range(M):
        base = a*H
        left = prefix[base+H//2]-prefix[base]
        right = prefix[base+H]-prefix[base+H//2]
        assert (left+right)**2+(left-right)**2 == 2*(left**2+right**2)
        c.append(left-right)
    assert all(c[a] == -c[a+M//2] for a in range(M//2))
    # Independently evaluate all finite Fourier predictions for c.
    predicted = [0j] * M
    for r in range(3*P):
        if gcd(r, 6) != 1:
            continue
        h = (r*3**(d-1)) % P
        f = sum(terminal[x]*e(-h*x/P) for x in range(P))/P
        w = sum((1 if 2*v < H else -1)*e(r*v/(3*P)) for v in range(H))
        for a in range(M):
            predicted[a] += f*w*e(r*a/M)
    assert max(abs(x-y) for x, y in zip(c, predicted)) < 1e-8
    return c


if __name__ == "__main__":
    for depth in (1, 2):
        last = []
        for date in range(4):
            now = finite_row(date, depth)
            if last:
                assert sum(x*y for x, y in zip(now, last+last)) == 0
            last = now
    print("Finite grid, terminal transform, energy and orthogonality passed.")

