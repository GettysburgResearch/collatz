"""Upper corrections in Third.md. Also run half.cpp for the finite floor."""
from fractions import Fraction as F
from check_packing import exit_bound


def run():
    shell = max(sum(F(1, r) for r in range(15, 30) if r % 3 != d)
                for d in range(3))
    high = (shell*exit_bound(q=1024) + F(8*40, 2**34))/3
    middle = F(4*31*18, 3*2**24)
    t = high + middle
    product = F(7979, 10000)*(1-t+t*t/2-t**3/6)
    assert high < F(17819, 100000) and product > F(6676, 10000)
    print("shell weight", shell)
    print("high <", int(high*10**9)+1, "/ 10^9")
    print("middle", middle)
    print("product >", int(product*10**9), "/ 10^9")


if __name__ == "__main__":
    run()
