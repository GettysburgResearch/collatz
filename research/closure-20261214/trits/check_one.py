"""Finite exact checks of ONE, TWO and ANTIPHASE. No asymptotic claim."""

from math import erf, exp, log2, pi, sqrt


def path(x, n):
    bits = []
    endpoint = None
    first_hit = None
    for j in range(6*n+1):
        if j == n:
            endpoint = (sum(bits), x)
        if first_hit is None and x == 1:
            first_hit = j
        if first_hit is not None:
            assert 2*(x % 2)-1 == (-1)**(j-first_hit)
        bits.append(x % 2)
        x = (x+bits[-1]*(2*x+1))//2
    return endpoint, bits


def adjacent(n):
    prior, left = path(2**n, n)
    trials = 0
    survivors = 0
    for a in range(2**n, 2**(n+1)):
        current, right = path(a+1, n)
        survivors += (current != prior)
        if current == prior:
            assert left[n:] == right[n:]
        for t in range(5*n, 6*n+1):
            assert left[t] == right[t] or current != prior
            assert (2*left[t]-1)*(2*right[t]-1) == 1-2*(left[t] != right[t])
            trials += 1
        prior, left = current, right
    assert survivors > 0
    return trials


def two(n):
    parity_count = 0
    d = 3**n
    bits = 7*n+2
    modulo = 2**bits
    inverse = pow(d, -1, modulo)
    for m in range(2**(3*n), 2**(3*n+1)):
        x = m*inverse % modulo
        p = m
        record = []
        for j in range(bits):
            e = x % 2
            assert e == p % 2
            x = (3**e*x+e)//2
            p = (3**e*p+e*d)//2
            if j >= bits-2:
                record.append(e)
        i, j = record
        assert i+j-1 == i*j-(1-i)*(1-j)
        parity_count += 1
    return parity_count


def integrals():
    # A numerical cross-check of the derivative factor in ONE (5).
    # After r = sqrt(t) x the tail beyond x = 10 is negligible here.
    for t in (.01, .05, .1, .5):
        for d in (.2, 1., 3.):
            h = 1/20000
            value = sum(
                x * exp(-x*x) * erf(sqrt(d*t)*x)
                for x in ((j+.5)*h for j in range(10*20000))
            ) * (2*h/sqrt(pi*t))
            assert abs(value-sqrt(d/(pi*(1+d*t)))) < 1e-10
    mu = 1-log2(3)/2
    assert (9/35)*(5.99-1/mu)-(5.01-1/mu) > 0.10*(5.99-5.01)
    assert .01 > (5*mu-1)/10


if __name__ == "__main__":
    pairs = sum(adjacent(n) for n in range(1, 15))
    words = sum(two(n) for n in range(1, 6))
    integrals()
    print(f"{pairs} adjacent date checks, {words} rational two-bit checks")
    print("12 numerical Gaussian factors within 1e-10")

