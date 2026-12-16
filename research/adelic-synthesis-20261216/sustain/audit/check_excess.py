"""Integer checks of finite trit transfer, entropy and threshold in EXCESS.md."""
from fractions import Fraction


def verify():
    # The vector search uses integer rounding. Only the final test below
    # is needed to validate the resulting vector.
    M = 3**10
    n = 3*M
    rows = [((2*x-1)//3) % M if x % 3 == 2 else 0 for x in range(n)]
    rotations = []
    for j in range(6):
        s = 1 << j
        step = pow(2, s, n)
        rotations.append((s, [(x*step) % n for x in range(n)]))
    v = [(1 << 20) if x % 3 else 0 for x in range(M)]
    weights = [((1 << 28)*7**s)//10**s for s, _ in rotations]
    for _ in range(60):
        a = [v[i] for i in rows]
        for coeff, (_, indices) in zip(weights, rotations):
            a = [value + ((coeff*a[i]) >> 28) for value, i in zip(a, indices)]
        v = [max(row) for row in zip(a[:M], a[M:2*M], a[2*M:])]
    assert all((v[x] > 0) == (x % 3 != 0) for x in range(M))
    # Exact weighted transfer through 64 terms. After length b, scale
    # is 10**(b-1). Doubling uses 10**b A + 7**b (shifted A).
    a = [v[i] for i in rows]
    for s, indices in rotations:
        den, num = 10**s, 7**s
        a = [den*value + num*a[i] for value, i in zip(a, indices)]
    # Full geometric tail <= max(v)*(7/10)**64/(1-7/10).
    tail = max(v)*7**64
    for x in range(n):
        if x % 3:
            assert 1000*(3*a[x]+tail) <= 1129*3*10**63*v[x % M]
        else:
            assert a[x] == 0
    print('verified all', 2*M, 'unit lifts; vector extrema',
          min(x for x in v if x), max(v))

    L = Fraction(15849, 10000)
    G = Fraction(23219, 10000)
    assert 3**10000 > 2**15849 and 5**10000 > 2**23219
    h = 3 - (3*L+5*G)/8
    assert h*(8-3*L)/5 < Fraction(31, 50)
    assert Fraction(10, 7)**50 * Fraction(1129, 1000)**30 < 2**31
    assert 2**31 * 13**50 < 20**50
    print('entropy and transfer exponents < 31/50 < log2(20/13)')


if __name__ == '__main__':
    verify()
