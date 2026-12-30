"""Exhaust small paired words and congruences. No asymptotic claims tested."""
from collections import defaultdict
from functools import lru_cache
from itertools import product
from math import comb


@lru_cache(None)
def B(w):
    y = 0
    for i, bit in enumerate(w):
        if bit:
            y = 3*y + (1 << i)
    return y


def masks(w, v):
    run = grade = 0
    later_w = later_v = 0
    key = []
    count = 1
    for x, y in zip(w[::-1], v[::-1]):
        if x == y and later_w == later_v:
            run += 1
            grade += x
        else:
            key.append((run, grade, x, y))
            count *= comb(run, grade)
            run = grade = 0
        later_w += x
        later_v += y
    key.append((run, grade))
    return tuple(key), count*comb(run, grade)


def mesh(w, v):
    n, h = len(w), sum(w)
    b = (B(v)-B(w))*pow(2, -n, 3**h) % (3**h)
    c = -b
    last = c
    q = r = m = 0
    for l in range(1, n+1):
        x, y = w[-l], v[-l]
        u = min(q+x, r+y)
        num = (1 << l)*c - B(w[-l:]) + B(v[-l:])
        d, rem = divmod(num, 3**u)
        assert rem == 0
        assert 3**(u-m)*d == 2*last - 3**(q-m)*x + 3**(r-m)*y
        last = d
        q, r, m = q+x, r+y, u
    return b


def runs(n):
    by_grade = defaultdict(list)
    for w in product((0, 1), repeat=n):
        by_grade[sum(w)].append(w)
    groups = {}
    for words in by_grade.values():
        for w, v in product(words, repeat=2):
            key, size = masks(w, v)
            offset = mesh(w, v)
            b, number, x, y = groups.setdefault(key, (offset, size, set(), set()))
            assert b == offset and number == size
            assert w not in x and v not in y
            x.add(w)
            y.add(v)
    assert all(len(x) == len(y) == s for b, s, x, y in groups.values())
    return len(groups)

def extension_test():
    total = 0
    for h in range(1, 5):
        mod = 3**(h+1)
        for gaps in product(range(1, 4), repeat=h):
            y = t = 0
            for j, gap in enumerate(gaps):
                t += gap
                y += 3**j * pow(2, -t, mod)
            x = y % (3**h)
            children = [(y + 3**h * pow(2, -t-i, mod)) % mod for i in (1, 2)]
            for a, b, c in product((1, 2, 4, -1), range(3), range(3)):
                def f(z):
                    return a*z + 3*b*z*z + 3*c*z**3

                trits = set()
                for z in children:
                    assert (f(z)-f(x)-(z-x)*(a+6*b*x+9*c*x*x)) % mod == 0
                    trits.add(f(z)//3**h % 3)
                assert len(trits) == 2
                for shift in range(3):
                    # A possible other arm has any two of the three children.
                    assert trits & {shift, (shift+1) % 3}
                total += 1
    return total


def exact_pairs():
    total = 0
    for s, t in product(range(5), repeat=2):
        # All exact affine pairs, with clock difference s-t.
        for u, v in product(product((0, 1), repeat=s), product((0, 1), repeat=t)):
            if sum(u) != sum(v):
                continue
            offset = B(v)-B(u)
            for w, z in product(product((0, 1), repeat=3), repeat=2):
                same = sum(w+u) == sum(z+v) and B(z+v)-B(w+u) == 8*offset
                assert same == (w == z)
                total += 1
    return total


if __name__ == "__main__":
    print("mask classes", sum(runs(n) for n in range(1, 9)))
    print("next trit extensions", extension_test())
    print("matched-prefix extensions", exact_pairs())
