"""Rational certificates for the unrounded profiles in SEPARATE.md."""
from fractions import Fraction as F
from itertools import product
from random import Random

rho = F(94639, 100000)
delta = 1-rho
delta_low = F(536, 10000)
d, l, b = F("5.9"), F("1.32"), F("22.185")
v = 1/(6*(d-1))
assert 81**94639 < 64**100000 < 81**94640
p = lambda x: rho*x+F(1, 2)-delta*((x+d)**2/2+d)-v
margins = [p(l), p(b), delta_low*(l+1)**2/2-v,
           delta_low*(b-l)*(b+l+d)/2-483*v]
assert min(margins) > 0
print("criterion margins", *margins)
c = F(31, 100)
assert (6*c*(2-c))**2*(1-2*c) > F("1.93")**2

profiles = 0
for n in (10, 20, 30):
    for rho in (F(2, 3), F(19, 20), F(99, 100)):
        Q, delta = 1/rho, 1-rho
        X = [F(k, n) for k in range(int(d*n)+1)]
        b2 = [Q*(1-x)-(1-x**2)/2 if x < 1 else 0 for x in X]
        b3 = [max(x-d+1, F(0))**2/2 for x in X]
        for i in range(n+1):
            z = F(i, n)
            low = min((Q-z)*x+h for x, h in zip(X, b2))
            high = max((1-z)*x-h for x, h in zip(X, b3))
            real = max(z*x-h for x, h in zip(X, b3))
            assert low == Q-F(1, 2)-z*z/2
            assert high == (1-z)*d-(1-z*z)/2
            assert real == z*(d-1)+z*z/2
            assert (delta*real+high-rho*low ==
                    (d-1)*(1-rho*z)-delta/2-z*(1-z))
            profiles += 1
print(profiles, "rows with all three profile extrema")


def branch(w):
    slope, offset = F(1), F(0)
    for e in w:
        slope = slope*3**e/2
        offset = (offset*3**e+e)/2
    return slope, offset


# Check actual affine words with unequal multipliers, including blank
# decorations. Tests do not assume that x follows the parity schedule.
rng = Random(20261212)
tested = 0
for _ in range(60):
    h = rng.randint(1, 6)
    m = [rng.randint(1, 4) for _ in range(h)]
    r = sum(m)
    V, G = [], []
    for t in m:
        bits = [1]*(4*t)+[0]*(2*t)
        rng.shuffle(bits)
        V.append(tuple(bits))
        G.append(tuple(rng.choices([0, 1], k=rng.randrange(9))))
    fg = [branch(g) for g in G]
    pins = [c0/(1-a0) for a0, c0 in map(branch, V)]
    e = [fg[i][0]*pins[i]+fg[i][1]-pins[(i+1) % h] for i in range(h)]
    length, ones = sum(map(len, G)), sum(map(sum, G))
    a, c0, tail = F(1), F(0), F(0)
    for n, i in product(range(6), range(h)):
        s, t = branch(V[i]*n+G[i])
        a, c0 = a*s, s*c0+t
        M = sum(m[:i+1])
        J = r*n+M
        f = r*n*(n-1)//2+M*n
        assert f == F(J*J-M*M, 2*r)-F(J-M, 2)
        U = 6*f+n*length+sum(map(len, G[:i+1]))
        W = 4*f+n*ones+sum(map(sum, G[:i+1]))
        assert 1/a == F(2**U, 3**W)
        tail -= e[i]/a
        assert (c0-pins[(i+1) % h])/a == -pins[0]-tail
        tested += 1
print(tested, "exact decorated run boundaries")
