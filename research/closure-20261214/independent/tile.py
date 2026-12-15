"""Exact finite checks of TILE, using stairs.py in the same directory."""
from fractions import Fraction as Q
from itertools import product
from stairs import stairs


def check(word):
    t = sum(word)
    N = 1 << t
    scale = Q(N, 3**len(word))
    m = 0
    w = []
    for i, e in enumerate(word):
        w.append(Q(1 << m, 3**(i+1)))
        m += e
    fibers = [[] for _ in range(N)]
    for digits in product(range(3), repeat=len(word)):
        value = sum(x*d for x, d in zip(w, digits))
        k = -value.numerator * pow(value.denominator, -1, N) % N
        fibers[k].append(value)
    U = [stairs(word, k, 0) for k in range(N+1)]
    for k, fiber in enumerate(fibers):
        assert sorted(fiber) == [h*scale-k for h in range(U[k], U[k+1])]
    M = sum(w)
    z = -M.numerator * pow(M.denominator, -1, N) % N
    assert fibers[z] == [M]
    # For a finite illustration, append the all-one gap tail.
    # At that tail V_1^{(n)}(1)=1, V_1^{(n)}(2) goes to positive
    # normalized height. Thus the largest zero at its start is 1.
    b = [1]
    for a in reversed(word):
        b.insert(0, ((b[0] << a) + 1)//3)
    assert stairs(word, b[0], 1) == 1
    assert stairs(word, b[0]+1, 1) > 1
    epsilon = [(b[i+1] << a)-3*b[i] for i, a in enumerate(word)]
    assert all(-1 <= e <= 1 for e in epsilon)
    assert sum(x*e for x, e in zip(w, epsilon)) - scale == -b[0]
    return N


if __name__ == "__main__":
    words = fibers = 0
    for n in range(1, 6):
        for w in product(range(1, 5), repeat=n):
            if sum(w) <= 9:
                words += 1
                fibers += check(w)
    print(f"Checked {words} prefixes and all {fibers} finite fibers.")
