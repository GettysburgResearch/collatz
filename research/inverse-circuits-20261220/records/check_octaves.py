"""Exact finite tests for Octaves (4), path masks and the record clock."""
from collections import Counter
from fractions import Fraction
from check_flux import row, step


def check_masks():
    # Coordinates are exp2(r) = z/(R*y). Use exact integer fractions.
    entries = 0
    for y in range(3, 27):
        for t in range(1, 18):
            for z in row(y, t, 11, 20):
                v = z
                j = 0
                for _ in range(t):
                    j += v & 1
                    v = step(v)
                assert v == y
                w = Fraction(z*3**j, 2**t*y)
                assert 0 < w <= 1
                x = step(z)
                r = Fraction(2**(t-1), 3**(j-(z & 1)))
                assert w == Fraction(2*x-(z & 1), 2)/(r*y)
                for n in [z.bit_length()-2, z.bit_length()-1, z.bit_length()]:
                    g = Fraction(2**t*y, 3**j * 2**n)*w
                    inside = (1 <= g < 2)
                    assert inside == (2**n <= z < 2**(n+1))
                    if inside:
                        assert g * Fraction(y, z)/y == Fraction(1, 2**n)
                entries += 1
    print("exact path weights", entries)


def timing(x):
    v = x
    d = best = last = t = 0
    terminal = x
    q = 0
    maximum = 0
    while v != 1:
        assert t < 10000
        q += v & 1
        t += 1
        d = 11*t-20*q
        v = step(v)
        if d > best and v > 2:
            best, last, terminal = d, t, v
            maximum = max(maximum, abs(2*q-t))
    # After first hit the state stays in the cutoff, including future records.
    return last, terminal, t, maximum


def check_tiling(n, d):
    # Verify covering, margin and number of pieces for every possible prefix.
    for i in range(n+1):
        blocks = Counter()
        stack = [(0, n)]
        covered = 0
        while stack:
            s, h = stack.pop()
            if s >= i:
                continue
            if s+d*h <= i or h == 1:
                assert s == covered and s+h <= i and s % h == 0
                covered += h
                blocks[h] += 1
            else:
                stack.extend([(s+h//2, h//2), (s, h//2)])
        assert covered == i
        assert all(v <= 2*d+2 for v in blocks.values())


if __name__ == "__main__":
    check_masks()
    for d in [3, 17, 63]:
        check_tiling(1024, d)
    print("n  total  misses_5n  J_over_5n  remaining_over_5n  terminals")
    cache = {}
    for n in range(3, 17):
        misses = pre = post = 0
        terms = set()
        for x in range(2**n, 2**(n+1)):
            j, y, t, _ = timing(x)
            if y not in cache:
                cache[y] = timing(y)
            assert (cache[y][0], cache[y][1], cache[y][2]) == (0, y, t-j)
            terms.add(y)
            misses += t > 5*n
            pre += j > 5*n
            post += t-j > 5*n
        print(n, 2**n, misses, pre, post, len(terms))
