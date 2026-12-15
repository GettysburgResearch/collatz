"""Finite replay for UNIFORM and the two-gap padding of EXCESS. Python 3.11+."""

from fractions import Fraction
from itertools import product


def shortcut(x):
    return (x + (x & 1) * (2 * x + 1)) // 2


def inverse(y, n, odd, budget):
    if not n:
        yield (y,), ()
        return
    if odd:
        letters = range(1, budget - n + 2)
    else:
        letters = range(2)
    for letter in letters:
        if odd or letter:
            z, r = divmod((y << (letter if odd else 1)) - 1, 3)
            if r:
                continue
        else:
            z = 2 * y
        for sites, steps in inverse(z, n - 1, odd, budget - letter):
            yield sites + (y,), steps + (letter,)


def levels(word, odd):
    a = [Fraction(1)]
    for e in word:
        a.append(a[-1] * Fraction(3 if odd or e else 1, 2**e if odd else 2))
    return a


def check(w, y, odd=False):
    n = len(w)
    m = levels(w, odd)
    b = 2 if odd else 3
    starts = set()
    for sites, v in inverse(y, n, odd, sum(w) + 7):
        assert sites[0] not in starts
        starts.add(sites[0])
        a = levels(v, odd)
        j = a.index(min(a))
        d = 0
        for i in reversed(range(j, n)):
            d += (v[i] - w[i]) * (1 if odd else -1)
            assert d >= 0
            assert m[n] * a[i] == b**d * m[i] * a[n]
        upper = Fraction(0)
        for i in range(j, n):
            z = min(1, b**d * m[j] / m[i])
            assert a[j] / a[i] <= z
            upper += z
        assert 0 <= 3 * (b**d * m[j] * y / m[n] - sites[j]) <= upper
        v0 = y - sites[0] * a[n]
        assert v0 >= 0
        assert 0 <= 3 * (sites[j] - sites[0] * a[j]) <= j
    return len(starts)


def pad(y, v):
    """Input a binary word to the odd target y with at least one one."""
    lengths = []
    for i, e in enumerate(v):
        if e:
            if not lengths:
                skip = i
            lengths.append(1)
        elif lengths:
            lengths[-1] += 1
    z = y
    for g in reversed(lengths):
        z, r = divmod((z << g) - 1, 3)
        assert z & 1 and not r
    extra = 9 + skip
    if z % 3 == 0:
        z = 4 * z + 1
        lengths[0] += 2
        extra -= 2
    for h in range(1, 7):
        u, r = divmod((z << h) - 1, 3)
        if not r and ((u << (extra - h)) - 1) % 3 == 0:
            out = [extra - h, h] + lengths
            assert sum(out) == len(v) + 9 and len(out) == sum(v) + 2
            x = y
            for g in reversed(out):
                x, r = divmod((x << g) - 1, 3)
                assert x & 1 and not r
            return x
    raise AssertionError("cannot pad")


def main():
    binary = set()
    for x in range(1, 4096, 2):
        xs = [x]
        w = []
        for _ in range(12):
            e = x & 1
            if e == 0 and 0 in w[-2:]:
                break
            w.append(e)
            x = shortcut(x)
            xs.append(x)
            for i in range(len(w)):
                binary.add((tuple(w[i:]), x))
    print("shortcut words, paths", len(binary), sum(check(w, y) for w, y in binary))
    count = paths = 0
    for n in range(1, 8):
        for w in product((1, 2), repeat=n):
            if any(a == b == 2 for a, b in zip(w, w[1:])):
                continue
            mod = 3**n
            z = 0
            for g in w:
                z = ((3 * z + 1) * pow(2, -g, mod)) % mod
            y = z if z & 1 else z + mod
            paths += check(w, y, odd=True)
            count += 1
    print("odd words, paths", count, paths)
    count = 0
    for y in range(1, 100, 2):
        for t in range(1, 15):
            seen = {}
            for _, v in inverse(y, t, False, 0):
                if not sum(v):
                    continue
                count += 1
                u = pad(y, v)
                seen[u] = seen.get(u, 0) + 1
                assert seen[u] <= 2 * (t + 1)
    print("padding cases", count)


if __name__ == "__main__":
    main()

