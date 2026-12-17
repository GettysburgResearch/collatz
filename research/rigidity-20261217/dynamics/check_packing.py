"""Finite test for (11) of PACKING.md. Check both examples of TRIPLE.md too."""
from fractions import Fraction

from check_triple import parity_word


def check_short_heights():
    for h in range(1, 1024):
        a = 3**h
        b = 2**a.bit_length()  # least power of two greater than a
        assert (b-a)*2**h > a-2**h
    print("Height inequality checked for h=1,...,1023.")


def check_example(c, initial, reflection):
    primes = [3, 5] if reflection else [2, 3, 5]
    p = 30
    word = parity_word(reflection)
    length = len(word)//p
    h = sum(word)//p
    assert length == 2*h == 2*len(primes)
    assert all(sum(word[t:t+2]) == 1 for t in range(0, len(word), 2))
    x, heights = initial, []
    for u in word:
        heights.append(x)
        assert x % 2 == u
        x = (3*x+c)//2 if u else x//2
    assert x == initial
    r = Fraction(3**h, 2**length)
    delta_power = r**(-p)
    # One pair per ordinary coordinate, in cyclic order.
    for i in range(h):
        for back in range(h):
            forward = h-1-back
            g = 3**back * 4**forward
            assert ((1+1/r)*g <=
                    c*(2**(length-h)-1)*(1-Fraction(2, 3)**h))
        assert 3**(h-1) + Fraction(4**h, 3) <= c*Fraction(1, 3)
    s = min(heights)
    w = sum(Fraction(s, x) for x, u in zip(heights, word) if u)
    t = heights.index(s)
    active = t % length//2
    slope = Fraction(3**sum(word[t-t%2:t]), 2**(t%2))
    cost = 0
    for i in range(h):
        if i == active:
            continue
        back = (active-i-1) % h
        forward = h-1-back
        cost += slope * 3**back * 4**forward
    assert w >= Fraction(3*p, c) * r / delta_power * cost
    print(f"c={c}, checks (5), (6), (10) passed.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    check_short_heights()
    check_example(631740362444191, 1190023566905567, False)
    check_example(213771625, 306560617, True)
