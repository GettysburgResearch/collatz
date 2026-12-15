"""Checks for SIX.md. Integer clock search and rational comparisons only."""

from fractions import Fraction
from functools import lru_cache


def require(condition):
    if not condition:
        raise AssertionError


def collisions(length, strict):
    # Construct the words from the last mismatch moving backwards.
    @lru_cache(None)
    def fill(n, d, gap):
        if d > n - int(strict):
            return ()
        if n == 0:
            return (((), ()),) if not strict and d == 0 else ()
        if n == 1 and strict:
            return (((2,), (1,)),) if d == 0 and gap % 3 == 1 else ()
        out = []
        for g in (1, 2):
            for h in range(max(1, g-d), g-d+n-int(strict)):
                e = d+h-g
                val = (1 << h)*gap + (1 << e) - 1
                if val % 3 == 0:
                    for a, b in fill(n-1, e, val//3):
                        out.append((a+(g,), b+(h,)))
        return tuple(out)

    for k in range(2, length-int(strict), 2):
        for a, b in fill(length-1, k, ((1 << k)-1)//3):
            for g in (1, 2):
                yield a+(g,), b+(g+k,)


def data(w):
    c, t = 0, 0
    for g in w:
        c, t = 3*c+(1 << t), t+g
    r = (c*pow(1 << t, -1, 3**len(w))) % (3**len(w))
    return t, c, r


def compatible(a, b, strict):
    require(len(a) == len(b))
    t, c, r = data(a)
    u, d, z = data(b)
    require(t-u == int(strict) and r == z)
    if not strict:
        require((c-d) % (3**len(a)) == 0)
        return (c-d)//(3**len(a))


def roof(w, terminal):
    a = Fraction(terminal)
    maximum = a
    for g in reversed(w):
        a = (1+(1 << g)*a)/3
        maximum = max(maximum, a)
    return maximum


def word(s):
    return tuple(map(int, s))


def show(w):
    return "".join(map(str, w))


if __name__ == "__main__":
    for strict, depth, count in ((False, 14, 6), (True, 16, 4)):
        for length in range(1, depth):
            require(not list(collisions(length, strict)))
        pairs = list(collisions(depth, strict))
        require(len(pairs) == count)
        for a, b in pairs:
            penalty = compatible(a, b, strict)
            print(show(a), show(b), "saving" if strict else "difference", penalty or 1)
    for block in ("1", "21", "22111", "2222111111"):
        require(roof(word(block), 7) == 7)
    a = word("212121212121221222112111111212112211121112211211111111112121121211")
    b = word("111111111111111111112111112113211112311111131112111122121121121425")
    require(compatible(a, b, False) == 6)
    require(7 < roof(a, 1) < Fraction(7001, 1000))
    c, d = (2, 1)+a, (1, 1)+b
    compatible(c, d, True)
    require(7 < roof(c, 1) < Fraction(7001, 1000))
    print("close collision", len(a), roof(a, 1))
