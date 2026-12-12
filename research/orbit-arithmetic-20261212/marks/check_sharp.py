"""Finite checks of nested repeated factors and realizable exponent words."""
from itertools import product


def affine(word):
    a = b = 1
    c = 0
    for letter in word:
        c = 3*c + b
        a *= 3
        b <<= letter
    return a, b, c


def triple(word):
    return word[:-1] + (word[-1]+2,) + word*2


def realize(word):
    # Solve for a large terminal odd value and reconstruct the entire segment.
    a, b, c = affine(word)
    t = c * pow(b, -1, a) % a
    t += (1-t%2 + 2**25)*a
    values = [t]
    for x in reversed(word):
        t, rem = divmod((t << x) - 1, 3)
        assert not rem and t > 0 and t % 2
        values.append(t)
    return values


def radical(n):
    r = 1
    p = 2
    while p*p <= n:
        if n % p == 0:
            r *= p
            while n % p == 0:
                n //= p
        p += 1
    return r*n


def check():
    words = 0
    for n in range(1, 8):
        for w in product(range(1, 4), repeat=n):
            a, b, c = affine(w)
            y = triple(w)
            assert affine(y) == (a**3, 4*b**3, c*(a+2*b)**2)
            if a%5 == b%5 == 1:
                assert affine(w*125)[2] % (125*c) == 0
            words += 1
    for n in range(1, 101):
        w = triple((2,)*n)
        a = 4**n - 3**n
        d = 2*4**n + 3**n
        c = affine(w)[2]
        assert c == a*d*d and 2*(a*d)**3 < c**2
        if n <= 16:
            assert 2*(radical(a)*radical(d))**3 < c**2
    physical = 0
    for q, h, m in ((48, 76, 1), (48, 76, 4), (212, 336, 22)):
        assert 2**h < 3**q and (3**q)**(3*m) < 2*(2**h)**(3*m)
        cut = lambda i: (i*h+q-1)//q
        word = tuple(cut(i+1)-cut(i) for i in range(q))
        assert word[-1] == 1
        base = triple(word*m)
        assert max(base) == 3
        vals = realize(base)
        assert max(vals) < 8*min(vals)
        for n in range(1, m+1):
            block = base[(m-n)*q:(m+2*n)*q]
            assert block == triple(word*n)
            a, b, c = affine(word*n)
            assert affine(block)[2] == c*(a+2*b)**2
            physical += 1
    print(f"checked {words} block identities, 100 constant words, "
          f"{physical} nested windows on 3 actual positive segments")


if __name__ == "__main__":
    check()
