"""Small exact checks for REGRET.md. No third-party dependencies."""


def point(k, sigma):
    n = 10*k
    a = 2*k+sigma
    modulus = 3**(n+4)
    b = (14*pow(3, n, modulus)*pow(2, -n, modulus)-1) % modulus
    z = ((3*b+1)*pow(2, -a, modulus)) % modulus
    if z % 2 == 0:
        z += modulus
    assert ((z << (a-1))+1) % 3**(n+1) == 0
    return z


def test(k, sigma):
    z = point(k, sigma)
    n, a = 10*k, 2*k+sigma
    h = n+3
    winning = (a,) + (1,)*n + (2, 1)

    x = z
    for g in winning:
        x, r = divmod((x << g)-1, 3)
        assert not r and x > 0 and x % 2 and x % 3
    assert x % 3 == 11 % 3
    assert x+1 >= 2**(8*k-4)

    # Exhaust all words through the claimed budget, with no unit constraint.
    # The unspent count measures excess over an all-ones suffix.
    def scan(x, left, spare):
        if not left:
            yield ()
            return
        if x % 3 == 0:
            return
        for b in range(3-x%3, spare+2, 2):
            y, r = divmod((x << b)-1, 3)
            assert not r
            for w in scan(y, left-1, spare+1-b):
                yield (b,)+w
    assert list(scan(z, h, a)) == [winning]
    for b in range(sigma, a-3, 2):
        y = ((z << b)-1)//3
        spare = a - (b-1) + (2*k)//3
        assert not any(scan(y, h-1, spare))


def test_cylinders():
    for sigma in (1, 2):
        for m in range(1, 9):
            mod = 3**m
            residues = {(-pow(2, 1-sigma, mod)*pow(4, -k, mod)) % mod
                        for k in range(3**(m-1))}
            assert len(residues) == 3**(m-1)
            assert all(z % 3 == 3-sigma for z in residues)


if __name__ == "__main__":
    test_cylinders()
    for k in range(2, 11):
        for sigma in (1, 2):
            test(k, sigma)
        print("Checked both classes through depth", 10*k+3)
