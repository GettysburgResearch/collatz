"""Run a finite instance of COMPACT using exact integers and fractions."""
from fractions import Fraction as F

from check_intervals import decode, legal


def gap(e):
    return (0,)*(e-1)+(1,)


def unit_step(x, least):
    for e in range(least, least+4):
        u = (x << e)-1
        if u % 3 == 0 and u % 9:
            return e, u//3
    raise AssertionError("unit lift")


def alternate(i, r, U):
    x, B, bits = -1, 0, ()
    while 2**B < F(3, 2)*U*(i+1)**32:
        e, x = unit_step(x, 2)
        B += e-1
        bits += gap(e)
    l = sum(bits)
    assert 2 <= l < r
    bits = (1,)*(r+1-l)+bits
    b, A, addr = legal(bits)
    assert addr == 3**(r+1)-1
    assert b <= 2*F(3, 2)**(r+1-l)
    assert A * 2**B == F(3, 2)**(r+1)
    return bits


def filler(i, a):
    d = 24+i.bit_length()
    r = 1
    while F(3, 2)**r < i**32:
        r += 1
    while True:
        w = a*3**d * F(3, 2)**r
        t = w.numerator.bit_length()-w.denominator.bit_length()
        if w < 2**t:
            t -= 1
        assert t >= d
        U = w/2**t
        if F(17, 16) <= U <= F(19, 16):
            return (0,)*(t-d)+(1,)*d, r, U
        r += 1


def instance():
    # Mark interval (1, 5/4) and a free initial trit address.
    live = (0,)*128
    saved = []
    for i in range(16, 32):
        b, A, _ = legal(live)
        assert F(1, 16) <= A*i**32 <= 1
        f, r, U = filler(i, A)
        live += f
        high = live+(1,)*r
        b, A, _ = legal(high)
        assert A == U and F(33, 32) < b < F(39, 32)
        saved.append(high)
        live += alternate(i, r, U)
        assert live[:len(high)] != high
        assert legal(live)[0] < F(1, 64)

    depth = sum(live)
    modulus = 3**depth
    y = legal(live)[2]+modulus
    if y % 2 == 0:
        y += modulus
    assert modulus < y < 3*modulus and y % 2 and y % 3
    for j, high in enumerate(saved):
        assert all(other[:len(high)] != high for other in saved[j+1:])
        b, A, _ = legal(high)
        z = (y-b)/A
        assert z.denominator == 1 and z % 3
        e, v = unit_step(int(z), 20)
        extended = high+gap(e)
        b1, A1, _ = legal(extended)
        assert 1 < b1 and b1+256*A1 < F(5, 4)
        assert (y-b1)/A1 == v
        decode(extended, y)
    print(f"{len(saved)} separated contributions at a common {depth}-trit address")


if __name__ == "__main__":
    instance()
