"""Finite arithmetic checks of STAIRS. Only the Fourier comparison uses floats."""
from cmath import exp, tau
from fractions import Fraction as Q
from itertools import product


def phase(x):
    return exp(1j * tau * (x % 1))


def stairs(word, k, shift, forward=True):
    for a in word if forward else reversed(word):
        if forward:
            k = -((shift - 3*k) // (1 << a))
        else:
            k = ((k << a) + shift) // 3
    return k


def test(word):
    N = 1 << sum(word)
    scale = Q(N, 3**len(word))
    t, w, m = [], [], 0
    for i, a in enumerate(word):
        t.append(m)
        w.append(Q(1 << m, 3**(i+1)))
        m += a
    weights = [x.numerator * pow(x.denominator, -1, N) % N for x in w]
    M = sum(w)
    R = 2*M - 1 + scale
    z = -sum(weights) % N
    U = [stairs(word, k, 0) for k in range(N)]
    V = [stairs(word, k, 1) for k in range(N)]
    B = [scale*y-k for k, y in enumerate(U)]
    C = [scale*y-k for k, y in enumerate(V)]
    assert min(B) == 0 and B.count(0) == 1
    assert max(B) == R and B.index(R) == (2*z+1) % N and B.count(R) == 1
    assert sum(B)*2 == N*R
    for h in range(N):
        assert B[(z+h) % N] == M+C[h]
        assert B[(z+h) % N] + B[(z+1-h) % N] == R
        assert U[h] >= V[h]
    y = z
    for a in word:
        assert y % 2 == 1
        y, r = divmod(3*y+1, 1 << a)
        assert r == 0
    assert y == U[z] and stairs(word, z+1, 0) == y+1
    for h in range(-8, 9):
        assert stairs(word, y+h, 0, False) == z + stairs(word, h, 1, False)
        assert stairs(word, 2*y-h, 0, False) == 2*z - stairs(word, h, 0, False)
    for j in range(1, sum(word)+1):
        q = 1 << j
        i = max(i for i, b in enumerate(t) if b < j)
        for r in sorted({1, q-1}):
            coef = -float(w[i]) / (1-phase((r*weights[i] % q)/q))
            for l in range(i):
                d = 1 << word[l]
                theta = (r*weights[l] % q)/q
                coef *= (1-phase(d*theta)) / (d*(1-phase(theta)))
            ft = sum(float(b) * phase((-r*h % q)/q)
                     for h, b in enumerate(B)) / N
            pt = sum(float(b-c) * phase((-r*h % q)/q)
                     for h, (b, c) in enumerate(zip(B, C))) / N
            assert abs(ft-coef) < 1e-8
            assert abs(pt-(1-phase((z*r % q)/q))*coef) < 1e-8
    if scale > 1:
        center = M/(scale-1)
        H = 1+2*center
        if H.denominator == 1:
            h = int(H)
            assert center.denominator == 1
            assert stairs(word, h, 0) == h
            for k in range(-8, 9):
                assert stairs(word, h-k, 0) == h-stairs(word, k, 0)
    return N


if __name__ == "__main__":
    words = probes = 0
    for n in range(1, 7):
        for word in product((1, 2, 3, 4), repeat=n):
            if sum(word) <= 8:
                words += 1
                probes += test(word)
    print(f"Checked {words} words and {probes} complete-period probes.")
