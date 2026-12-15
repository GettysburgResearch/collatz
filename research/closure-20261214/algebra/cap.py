"""Finite checks of the bounded-gap corrections in CAP. Python 3.11+."""

from itertools import pairwise
from random import Random

E = (0, 1, 5)
H = dict(zip(E, (0, 2, 4)))


def code(l, pos):
    return sum(3**i << (l - x) for i, x in enumerate(pos))


def check_edit(pos, previous, final):
    l = pos[-1]
    updated = pos[:-1] + [l - H[final]]
    assert code(l, updated) == code(l, pos) + 3**len(pos) * final
    assert all(1 <= b - a <= 50 for a, b in pairwise([-H[previous]] + updated))


def correction(D, r, t, z, initial=False):
    l = D * r
    M = 1 << l
    marker = 1 << (l - D)
    prev = next(e for e in E if (t - z + marker - M * e) % 3)
    if initial:
        assert prev == 0
    original = [D * i for i in range(1, r + 1)]
    new = original.copy()
    s = z + M * prev
    for i in range(1, r, 2):
        modulus = 3 ** min(i + 2, r)
        old = 3**(i - 1) << (l - D * i)
        j = next(j for j in range(0, 18, 1 if i == 1 else 2)
                 if (s + old * ((1 << j) - 1) - t) % modulus == 0)
        s += old * ((1 << j) - 1)
        new[i - 1] -= j
    delta = code(l, new) - code(l, original)
    assert z + M * prev + delta == s
    assert (s - t) % (3**r) == 0
    return [a - b for a, b in zip(original, new)], prev, delta


def test_slow():
    rng = Random(413)
    n = 0
    for D in (20, 21):
        for r in (4, 6, 10, 20, 40):
            if r >= 10:
                assert 18**(r // 2 - 1) > 3**r
            l = D * r
            q = 3**r
            for _ in range(150 if r > 6 else 1):
                pos = [D * i - (rng.randrange(18) if i % 2 == 0 and i < r else 0)
                       for i in range(1, r + 1)]
                d = code(l, pos)
                for initial in (False, True):
                    pairs = ((d % q, t) for t in range(q) if t % 3) if initial else (
                        (z, t) for z in range(q) for t in range(q))
                    if r > 4:
                        pairs = ((d % q if initial else rng.randrange(q), t)
                                 for t in (rng.randrange(q) for _ in range(12))
                                 if not initial or t % 3)
                    for z, t in pairs:
                        shifts, prev, delta = correction(D, r, t, z, initial)
                        new = [a - b for a, b in zip(pos, shifts)]
                        assert code(l, new) == d + delta
                        for final in E:
                            check_edit(new, prev, final)
                        n += 1
    print("slow corrections", n)


def test_padding():
    n = 0
    for d in range(2, 13):
        for R in range(15 * d, 18 * d + 1):
            for y in range(1, 180):
                if y % 3 == 0:
                    continue
                x = y
                g = []
                for j in range(d - 2):
                    lo = R // d - 5 if sum(g) * d >= j * R else (R + d - 1) // d
                    a = next(a for a in range(lo, lo + 6) if ((x << a) - 1) % 9 in (3, 6))
                    g.append(a)
                    x = ((x << a) - 1) // 3
                    assert abs(sum(g) * d - (j + 1) * R) <= 6 * d
                rem = R - sum(g)
                assert 24 <= rem <= 42
                b = next(b for b in range(1, 7) if ((x << b) - 1) % 3 == 0
                         and ((((x << b) - 1) // 3 << (rem - b)) - 1) % 3 == 0)
                g.extend((b, rem - b))
                assert sum(g) == R and max(g) <= 42 and g[-1] >= 18
                pos = [sum(g[:i]) for i in range(1, d + 1)]
                assert ((y << R) - code(R, pos)) % (3**d) == 0
                for e in E:
                    check_edit(pos, 5, e)
                n += 1
    print("padded base words", n)


def main():
    for central in range(1, 51):
        normal = [6, 12, 12 + central, 18 + central]
        moved = [7] + normal[1:]
        l = normal[-1]
        assert code(l, moved) == code(l, normal) - (1 << (l - 7))
        for e in E:
            check_edit(moved, 5, e)
    test_slow()
    test_padding()


if __name__ == "__main__":
    main()

