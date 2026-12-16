"""Small rational trit rows and numerical checks of the LOWPASS kernel."""

from cmath import exp
from fractions import Fraction as F
from math import ceil, cos, pi, sqrt


def trit_row(previous):
    L = 3 * len(previous)
    period = 2 * len(previous)
    result = []
    for z in range(L):
        t = z
        s = F(0)
        for a in range(1, period + 1):
            t = 2 * t % L
            if t % 3 == 1:
                s += F(9, 4**a) * previous[(t - 1) // 3]
        result.append(s / (1 - F(1, 4**period)))
    assert sum(result) == L
    assert result[0] == 0
    return result


def negative_step(w):
    x = 3 * w - 1
    return x // (x & -x)


def is_return(w, q):
    x = w
    for _ in range(q):
        x = negative_step(x)
        if x == w:
            return True
    return False


def conv(a, b):
    return [sum(v * b[(i - j) % len(a)] for j, v in enumerate(a))
            for i in range(len(a))]


def factors(L, z, dangerous):
    pairs = []
    for d in dangerous:
        b = min(z + d, L - z - d)
        j = (L + 4*b - 1) // (4*b)
        a = cos(2 * pi * j * b / L)
        assert a < 1e-12
        pairs.append((j, a))
    return pairs


def check_kernel(row, q, z, phi):
    L = len(row)
    dangerous = [d for d in range(1, L//2 + 1)
                 if is_return(d // (d & -d), q)]
    pairs = factors(L, z, dangerous)
    m = ceil(L / sqrt(z))
    triangle = [0.0] * L
    for j in range(1 - m, m):
        triangle[j % L] += (m - abs(j)) / m**2
    c = conv(triangle, triangle)
    for j, a in pairs:
        for _ in range(2):
            c = [((c[(i-j) % L] + c[(i+j) % L]) / 2 - a*c[i]) / (1-a)
                 for i in range(L)]
    assert min(c) > -1e-12 and abs(sum(c) - 1) < 1e-11
    spectral = sum(c[k] * phi[k] * exp(-2j * pi * k * z / L) for k in range(L)) * L
    physical = 0.0
    for n in range(-(L//2), L//2+1):
        t = (n-z) / L
        kernel = abs(sum(exp(2j * pi * j * t) for j in range(m)) / m)**4
        for j, a in pairs:
            kernel *= ((cos(2*pi*j*t)-a)/(1-a))**2
        if -n in dangerous:
            assert abs(kernel) < 1e-22
        assert -1e-12 <= kernel <= 1+1e-12
        physical += float(row[n]) * kernel
    assert abs(physical - spectral) < 1e-9
    assert physical >= float(row[z]) - 1e-11
    return len(pairs)


def main():
    row = [F(1)]
    last_phi = [1]
    cases = 0
    for q in range(1, 6):
        row = trit_row(row)
        L = len(row)
        assert row[-1] >= F(9, 4)**q
        for w in range(-L, L):
            assert row[2*w % L] <= 4 * row[w % L]
        phi = [sum(float(a) * exp(2j*pi*k*n/L) for n, a in enumerate(row))/L
               for k in range(L)]
        for k in range(L):
            # Shortcut stationary relation, independent of the grouped inverse recursion.
            assert abs(4*phi[2*k % L] - phi[k] -
                       3*exp(2j*pi*k/L)*last_phi[k % len(last_phi)]) < 5e-11
        last_phi = phi
        for z in range(1, L//4 + 1, 2):
            check_kernel(row, q, z, phi)
            cases += 1
    print("5 exact trit rows,", cases, "numerical translated Fourier tests passed")


if __name__ == "__main__":
    main()
