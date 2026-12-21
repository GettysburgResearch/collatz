"""Finite checks for SENSITIVITY and CORRELATION. No external dependencies."""

from cmath import exp, pi
from math import comb


def iterate(x, steps):
    odds = 0
    for _ in range(steps):
        odds += x % 2
        x = (3*x+1)//2 if x % 2 else x//2
    return x, odds


def sign(x, steps):
    return (-1)**(iterate(x, steps)[0] % 2)


def transitions(z, d):
    return ((z ^ (z << 1)) & ((1 << d)-1)).bit_count()


def fourier_masses(steps):
    size = 1 << (steps+1)
    values = [sign(x, steps) for x in range(size)]
    roots = [exp(2j*pi*x/size) for x in range(size)]
    masses = [
        abs(sum(f*roots[(x*k) % size] for x, f in enumerate(values))/size)**2
        for k in range(size)
    ]
    assert abs(sum(masses)-1) < 1e-10
    assert sum(masses[::2]) < 1e-10
    return masses


def check(n):
    p, j = n//2, n-n//2
    d = j+1
    M, size = 1 << n, 1 << d
    masses = fourier_masses(j)
    rows = [(4,1), (8,2), (24,4), (34,5), (49,7), (48,8)]
    assert all(iterate(r, 6) == (c, 2) for r, c in rows)
    inv = pow(9, -1, M)
    for y in range(M):
        assert any(M//2 <= (inv*(y-c)) % M < M-M//32 for _, c in rows)
    for z in range(size):
        bits = [0] + [(z >> i) & 1 for i in range(d)]
        digits = [a-b for a, b in zip(bits, bits[1:])]
        assert z == sum(s << i for i, s in enumerate(digits)) % size
        assert transitions(z, d) == sum(abs(s) for s in digits)
        assert sum(1-(exp(2j*pi*z*(1 << i)/size)).real
                   for i in range(d)) >= transitions(z, d)-1e-8
    values = [sign(x, n) for x in range(M)]
    for i in range(p, n-4):
        shift = 9 << i
        changed = 0
        for x, f in enumerate(values):
            q, rem = divmod(x+shift, M)
            changed += f != (-1)**q*values[rem]
        expected = sum(
            comb(p, q)*mass*(1-exp(2j*pi*((9*k*3**q << (i-p)) % size)/size).real)
            for q in range(p+1) for k, mass in enumerate(masses)
        ) / (2 << p)
        assert abs(changed/M-expected) < 1e-8
    total = sum(f != values[x ^ (1 << i)]
                for x, f in enumerate(values) if x >= M//2 for i in range(n-1))
    print(f"N={n}, influence {2*total/M:.6f}, arithmetic checks pass")


if __name__ == "__main__":
    for n in range(10, 18):
        check(n)
