"""Finite low-orbit corrections and the second packing certificate."""
from fractions import Fraction as F
from array import array
from check_packing import exit_bound


def low_check():
    scale = 2**24
    B = 2**20
    lower = array("I", [0])*B
    lower[2] = scale
    largest = 0
    for i in range(3, B):
        x = i
        p = r = 1
        while x >= i:
            if x % 2:
                x = 3*x+1
                p *= 3
            x //= 2
            r *= 2
            assert r <= 2**1024
        assert x >= 2
        lower[i] = lower[x]*p*i//(r*x)
        largest = max(largest, r.bit_length()-1)
    value = min(lower[2:])
    assert value*1000 > 795*scale
    print("low product lower", F(value, scale),
          "through", B-1, "maximum strict-descent time tested", largest)


def run():
    low_check()
    high = (F(1, 2)*exit_bound(b=20)+F(8*40, 2**20))/3
    assert high < F(416, 1000)
    print("high correction <", (int(high*10**9)+1), "/ 10^9")
    # e^(-.416) exceeds the cubic Taylor lower bound.
    u = F(416, 1000)
    assert F(795, 1000)*(1-u+u*u/2-u**3/6) > F(52, 100)
    # e^(-.186) evaluated one order further for the higher floor.
    v = F(186, 1000)
    assert 1-v+v*v/2-v**3/6 > F(83, 100)


if __name__ == "__main__":
    run()
