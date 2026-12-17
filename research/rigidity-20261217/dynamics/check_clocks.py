"""Exact finite controls for CLOCKS.md and STABILITY.md, Python >= 3.10."""
from fractions import Fraction
from math import gcd
from random import Random


def vtwo(n):
    assert n
    return (n & -n).bit_length()-1


def trajectory(x, c, steps):
    assert x > 0 and c > 0 and x % 2 == c % 2 == 1
    xs, v, g, offset = [x], [0], [x], [0]
    for i in range(steps):
        y = 3*xs[-1]+c
        a = vtwo(y)
        xs.append(y >> a)
        v.append(v[-1]+a-1)
        g.append(xs[-1] << v[-1])
        offset.append((g[-1] << (i+1))-x*3**(i+1))
        assert 2*g[-1] == 3*g[-2]+(c << v[-2])
        assert offset[-1] == 3*offset[-2]+(c << (i+v[-2]))
    return xs, v, g, offset


def check_record():
    xs, v, g, offset = trajectory(104899295810901231, 1, 334)
    n = len(xs)-1
    assert max(xs[:-1]) < xs[n]
    h = xs[n].bit_length()-1
    assert h == 76

    # Exact floors of 45 log2(x_N)/32, 3 log2(x_N)/8, 3 log2(x_N)/25.
    length, wide, narrow = [
        ((xs[n]**num).bit_length()-1)//den
        for num, den in [(45, 32), (3, 8), (3, 25)]
    ]
    assert (length, wide, narrow) == (108, 28, 9)
    rows, bits = length-wide+1, 23  # smaller than the asymptotic D here
    assert (wide*(g[n] << bits)) < (3**rows << v[n-wide])
    assert (wide*3**(wide-1) << bits) < xs[n]
    outputs = (wide << (bits+v[n]-v[n-length]))+1
    assert outputs**(narrow-1) < 1 << (bits*wide)

    # A direct modular proof of full rank on the narrow windows.
    for values, end, width in [
            ([1 << t for t in v], n, length),
            ([1 << (i+t) for i, t in enumerate(v)], n, length),
            (offset, n+1, length+1)]:
        p = 1000000007
        matrix = [[values[end-1-i-j] % p for j in range(narrow)]
                  for i in range(width-narrow+1)]
        for j in range(narrow):
            pivot = next(i for i in range(j, len(matrix)) if matrix[i][j])
            matrix[j], matrix[pivot] = matrix[pivot], matrix[j]
            inverse = pow(matrix[j][j], -1, p)
            for i in range(j+1, len(matrix)):
                factor = matrix[i][j]*inverse % p
                matrix[i] = [(a-factor*b) % p
                             for a, b in zip(matrix[i], matrix[j])]
    print("Record, last window, width, auxiliary width, bit bound:",
          xs[n], length, narrow, wide, bits)


def det(matrix):
    arr = [list(map(Fraction, row)) for row in matrix]
    result = Fraction(1)
    for j in range(len(arr)):
        pivot = next((i for i in range(j, len(arr)) if arr[i][j]), None)
        if pivot is None:
            return 0
        if pivot != j:
            result = -result
            arr[j], arr[pivot] = arr[pivot], arr[j]
        result *= arr[j][j]
        for i in range(j+1, len(arr)):
            factor = arr[i][j]/arr[j][j]
            arr[i] = [a-factor*b for a, b in zip(arr[i], arr[j])]
    assert result.denominator == 1
    return int(result)


def check_shift(xs, v, rng):
    n, width, rows, kmax = len(xs)-1, 12, 20, 5
    beta = Fraction(rng.randrange(10), 16)
    f = lambda j: int(beta*j)
    q = [rng.randrange(-16, 17) for _ in range(width)]
    if gcd(*q) != 1:
        q[rng.randrange(width)] = 1
    scale = 2+v[n]  # arbitrary common power suffices for this identity
    entry = lambda i, j: 1 << (v[n-1-i-j]-v[n]+f(i+1)+f(j)+scale)
    original = [sum(entry(i, j)*q[j] for j in range(width))
                for i in range(rows)]
    z = [[0]*(kmax+1) for _ in range(width+kmax)]
    for k in range(kmax+1):
        ceiling = -((-beta*k)//1)
        for j in range(width):
            z[j+k][k] = q[j] << (ceiling-f(j+k)+f(j))
        for i in range(rows-kmax):
            out = sum(entry(i, j)*z[j][k] for j in range(width+kmax))
            assert out == original[i+k] << (ceiling-f(i+1+k)+f(i+1))
    first = min((vtwo(c)-(beta*j-f(j)), j)
                for j, c in enumerate(q) if c)[1]
    diagonal = sum(vtwo(z[first+k][k]) for k in range(kmax+1))
    assert vtwo(det(z[first:first+kmax+1])) == diagonal <= kmax+1
    for p in (3, 5, 7, 11):
        first = next(j for j in range(width) if q[j] % p)
        assert det(z[first:first+kmax+1]) % p


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    check_record()
    rng = Random(20261217)
    cases = [(1, 5), (27, 1), (91, 7), (104899295810901231, 1)]
    for x, c in cases:
        xs, v, _, _ = trajectory(x, c, 64)
        if (x, c) == (1, 5):
            assert set(xs) == {1}
        for _ in range(40):
            check_shift(xs, v, rng)
    print("Shift tests:", len(cases)*40)
