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
    # Comparison with PR 237 CEILING. Only the next upper is
    # unconditional. The middle cost here assumes its delay input.
    high65 = (shell*exit_bound(q=1024, b=65) + F(8*80, 2**65))/3
    assert high65 < F(39774, 10**6)
    gap = F(266, 1000) - high65 - F(2480, 3*2**24)
    assert gap > 0 and F(7979, 10000)*(1+gap+gap**2/2+gap**3/6) > 1
    print("high65 <", int(high65*10**9)+1, "/ 10^9")
    print("shell weight", shell)
    print("high <", int(high*10**9)+1, "/ 10^9")
    print("middle", middle)
    print("product >", int(product*10**9), "/ 10^9")


if __name__ == "__main__":
    run()
