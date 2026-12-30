"""Constant checks in Gap.md. The three C++ checks are separate inputs."""
from fractions import Fraction as F


def run():
    floor = 2**34
    target = F(2047, 2048)
    slope = F(1023, 1024)
    error = F(3, 2)**34 / floor
    assert slope + error < target
    assert (1 + error/slope) / F(1025, 1024) < target
    k = 2**20
    assert F(1534, 3*target) < k * (1/target-1)
    assert F(1534+558, 3) < k
    assert 3**15 < 2**24 and 3**36 < 2**58
    cost = F(60426, 10**6) + F(2*k, floor) + F(1, 3*floor) + F(93, 2097152)
    product = F(7979, 10000)*(1-cost+cost**2/2-cost**3/6)
    assert product > F(750988448, 10**9)
    # Four alternating terms bound log(1+1/3) from below.
    assert sum(F((-1)**(i+1), i*3**i) for i in range(1, 5)) > F(2864, 10**4)
    gap = F(2864, 10000) - cost
    assert gap > 0
    assert F(7979, 10000)*(1+gap+gap**2/2+gap**3/6+gap**4/24) > 1
    print("cost beyond low product", cost)
    print("product >", int(product*10**9), "/ 10^9")


if __name__ == "__main__":
    run()
