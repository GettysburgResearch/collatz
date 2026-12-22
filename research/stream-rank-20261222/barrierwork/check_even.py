"""Checks for Even.md. Python 3.10+, no third-party dependencies."""
from itertools import combinations_with_replacement as pairs


def carry():
    u = [pow(2*pow(3, -1, 256), j, 256) for j in range(9)]
    for a, b in pairs(range(9), 2):
        for c, d in pairs(range(1, 9), 2):
            assert (1+u[a]+u[b]-u[c]-u[d]) % 256
    print("1620 reduced cases excluding a missing zero passed")


def test(k, n):
    N = 2**k
    Q = 3**(k-1)
    C = [Q-N+2**j*3**(k-1-j) for j in range(k)]
    x = []
    for bits in range(4):
        indices = [(k-2, k-3, k-3, k-1)[bits]]+[(0, k-2, k-2, k-1)[bits]]*(n-1)
        launch = -sum(N**i*pow(Q, -i-1, N**n)*C[a] for i, a in enumerate(indices))
        t = (launch-1) % N**n+1
        x.append(t)
        for a in indices:
            for j in range(k):
                assert t % 2 == (j != a)
                t = (3*t+1)//2 if t%2 else t//2
    assert (x[0]+x[3]-x[1]-x[2]) % N**n == 0


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("assertions must be enabled")
    carry()
    for k in range(8, 25):
        for n in range(1, 13):
            test(k, n)
    print("816 positive launches passed, widths 8-24 and lengths 1-12")
