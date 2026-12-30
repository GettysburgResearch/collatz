"""Concrete double loss in characteristic three. Stdlib, coefficients low first."""
# Arithmetic modulo t^8 - t^7 - t^6 + t^4 + t^3 + t^2 + t + 1.
P = [1, 1, 1, 1, 1, 0, 2, 2, 1]


def trim(a):
    while a and not a[-1]:
        a.pop()
    return a


def rem(a, b):
    a = a[:]
    while len(a) >= len(b):
        j = len(a)-len(b)
        c = a[-1]*b[-1]  # b[-1] is its own inverse
        for i, v in enumerate(b):
            a[i+j] = (a[i+j]-c*v) % 3
        trim(a)
    return a


def gcd(a, b):
    while b:
        a, b = b, rem(a, b)
    return a


def power(n):
    a = [1]+[0]*7
    for _ in range(n):
        a = [(x-v*a[-1]) % 3 for x, v in zip([0]+a, P[:-1])]
    return a


def example():
    # Irreducibility by Frobenius, since 2 is the only prime dividing 8.
    assert power(3**8) == power(1)
    z = power(3**4)
    z[1] = (z[1]-1) % 3
    assert len(gcd(P, trim(z))) == 1
    assert power(1640) == power(0)
    for p in [2, 5, 41]:
        assert power(1640//p) != power(0)
    # The second loss equation (t^3+t^2)^4=t^3.
    assert not rem([0, 0, 0, 2]+[0]*4+[1, 1, 0, 1, 1], P)
    # The sequence Tr(t^(4n+1)). Use the first coordinate functional
    # after adding all Frobenius conjugates.
    powers = [power(0)[0]]
    a = power(0)
    for _ in range(1, 1640):
        a = [(x-v*a[-1]) % 3 for x, v in zip([0]+a, P[:-1])]
        powers.append(a[0])
    return [sum(powers[(4*n+1)*3**j % 1640] for j in range(8)) % 3
            for n in range(410)]


def dimension(a):
    d = len(a)
    b = [(a[(n+1) % d]-a[n]) % 3 for n in range(d)]
    return d+1-len(gcd([2]+[0]*(d-1)+[1], trim(b)))


if __name__ == "__main__":
    a = example()
    for j in range(5):
        n = len(a)
        d = dimension(a)
        print(j, "period supplied", n, "difference dimension", d)
        assert d == [8, 8, 16, 24, 48][j]
        a = [v for i in range(n) for v in [a[i], a[(3*i+2) % n]]]
