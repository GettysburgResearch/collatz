"""Direct integer checks for Delay.md. No packages required."""
from itertools import combinations_with_replacement, product


def slot(x, k):
    assert x > 0
    parity = []
    for _ in range(k):
        parity.append(x & 1)
        x = (3*x+1)//2 if x & 1 else x//2
    assert sum(parity) == 1
    return x, parity.index(1)


def digits():
    for k in range(1, 81):
        pairs = list(combinations_with_replacement([1 << a for a in range(k)], 2))
        assert len(set(sum(pair) % (1 << k) for pair in pairs)) == len(pairs)
    for k in range(1, 14):
        N = 1 << k
        for a in range(k):
            x = (-pow(3, -1, N)*(1 << a)) % N
            assert slot(x, k) == ((3*x+(1 << a))//N, a)
    print("Two-sum property through width 80 and slot residues through width 13 passed")


def sharp():
    for D in range(1, 7):
        k = 2*3**(D-1)+1
        assert all(pow(2, m, 3**D) != 1 for m in range(1, k-1))
        N = 1 << k
        r = (1 << (k-1))-1
        assert r % (3**D) == 0
        V = (r//3**D)*N**(D-1)
        weights = [V*3**j//N**j for j in range(D)]
        A = (-pow(3, -1, N)) % N + N*(1+sum(weights)//N)
        B = (3*A+1)//N
        for suffix in product((0, 1), repeat=D):
            p = -sum(x*y for x, y in zip(weights, suffix))
            result, odd = slot(A+p, k)
            assert odd == (k-1)*suffix[-1]
            for c in (0, 1):
                target = (c,)+suffix[:-1]
                p1 = -sum(x*y for x, y in zip(weights, target))
                assert result == B+V*c+p1
        print("Delay", D, "sharp width", k, "all suffix transitions passed")


def finite():
    total = 0
    for n in range(2, 11):
        N = 4**n
        rho = 4*pow(3, -1, N) % N
        for D in range(1, n):
            V = 4**(D-1)*pow(3**D, -1, N//4) % (N//4)
            assert V > 0
            classes = {}
            for raw in product((0, 1), repeat=n):
                total += 1
                p = 0
                X = 2+sum(V*pow(rho, j+1, N)*x for j, x in enumerate(raw))
                X = (X-1) % N+1
                for i, x in enumerate(raw):
                    result, odd = slot(2+p, 2)
                    p = result-2+V*x
                    assert p >= 0
                    X, pos = slot(X, 2)
                    assert odd == pos == (1 if i < D else 1-raw[i-D])
                key = (raw[-D:], p)
                assert key not in classes
                classes[key] = raw
    print(total, "finite positive launches through horizon 10 passed")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("assertions must be enabled")
    digits()
    sharp()
    finite()
