"""Check killed walk probabilities by two exact finite expansions."""
from collections import Counter
from fractions import Fraction as F
from math import comb, factorial, prod


def mass(t, j):
    if not (0 <= j <= t):
        return F(0)
    return F(comb(t, j), 2**t)


def check(i, r, t):
    def R(u, j):
        return mass(t-u, t//2-j)/mass(t, t//2)
    live = Counter({r: 1})
    result = R(i, r)
    for u in range(i, t):
        new = Counter()
        for v, count in live.items():
            for bit in (0, 1):
                w = v+bit
                assert R(u+1, w) == R(u, v)*(1+F((1-2*bit)*(2*v-u), t-u))
                if 2*(u+1) <= 5*w <= 3*(u+1):
                    new[w] += count
                else:
                    result -= F(count, 2**(u+1-i))*R(u+1, w)
        live = new
    assert result == F(live[t//2], 2**(t-i))/mass(t, t//2)


def higher_orders():
    for order in range(1, 11):
        nodes = range(1, order+1)
        c = {j: prod(F(j, j-b) for b in nodes if b != j) for j in nodes}
        for k in range(order+1):
            value = sum(c[j]*F(1, j**k) for j in nodes)
            expected = F((-1)**(order+1), factorial(order)) if k == order else int(k == 0)
            assert value == expected
    for i in range(1, 31):
        for r in range(i+1):
            for bits in ([0]*(i-r)+[1]*r, [1]*r+[0]*(i-r)):
                t, v, first, ratio = 100, 0, 0, F(1)
                for u, bit in enumerate(bits):
                    num = (1-2*bit)*(2*v-u)
                    first += num
                    ratio *= 1+F(num, t-u)
                    v += bit
                assert ratio == mass(t-i, t//2-r)/mass(t, t//2)
                assert 2*first == i-(2*r-i)**2


def first_maximum():
    # Test exact 3/5 prefixes with arbitrary endpoints. For first hits
    # at 1 use a nearby slope 14/25 and adapt the length inequality.
    count = exact = 0
    for x in range(2, 1 << 15):
        y, odd, peak, a, b, v = x, 0, 0, 0, 0, x
        for t in range(1, 500):
            odd += y % 2
            y = (3*y+1)//2 if y % 2 else y//2
            if 11*t-20*odd > peak:
                peak, a, b, v = 11*t-20*odd, t, odd, y
            if 5*odd == 3*t:
                assert 9*(t-a) >= t
                assert (v-10)*2**a <= x*3**b <= v*2**a
                exact += 1
            if y == 1:
                break
        assert y == 1
        if 25*odd < 14*t:
            continue
        assert 45*(t-a) >= t
        assert (v-10)*2**a <= x*3**b <= v*2**a
        q, w = 0, v
        for j in range(1, t-a+1):
            q += w % 2
            w = (3*w+1)//2 if w % 2 else w//2
            assert 20*q >= 11*j
        assert w == 1 and q+b == odd
        count += 1
    assert count > 0 and exact > 0
    print("First maximum decompositions and exact prefixes", count, exact)


if __name__ == "__main__":
    higher_orders()
    first_maximum()
    tests = 0
    for t in (24, 40, 64, 100):
        for i in range(20, t+1, 7):
            for r in {(2*i+4)//5, i//2, 3*i//5}:
                check(i, r, t)
                tests += 1
    print("Killed binomial comparisons", tests)
