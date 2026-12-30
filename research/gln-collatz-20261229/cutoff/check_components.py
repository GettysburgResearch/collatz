"""Independent bounded checks. No extrapolation to infinite paths."""
from fractions import Fraction as Q


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def hits(nmax, cap):
    out = {(y, n): set() for y in range(1, 41) for n in range(1, nmax+1)}
    for x in range(1, (40 << cap)//3 + 1, 2):
        v, n, seen = x, 0, {x}
        for _ in range(cap):
            n += v % 2
            v = step(v)
            if v in seen or n > nmax:
                break
            seen.add(v)
            if v <= 40:
                out[v, n].add(x)
    for (target, n), row in out.items():
        def back(y, left, remaining):
            if not left:
                return [y]
            paths = []
            for gap in range(1, remaining+1):
                z, mod = divmod(2*y-1, 3)
                if not mod and z != target:
                    paths += back(z, left-1, remaining-gap)
                y *= 2
                if y == target:
                    break
            return paths
        assert sorted(back(target, n, cap)) == sorted(row)
    print("first visit sets", len(out), sum(map(len, out.values())))


def graph(t):
    # Two cycles and one ray collapsed at constant final mass.
    # Each input leaf has an infinite equal-split tree behind it.
    dst = {1: 2, 2: 1, 3: 3, 4: 5, 5: 6, 7: 1, 8: 2,
           9: 3, 10: 4, 11: 4, 12: 5, 13: 7, 14: 7}
    m = [0, 11, 11, 2, 4, 7, 7, 6, 5, 2, 1, 3, 3, 2, 4]
    p = [Q(v, 20) for v in m]
    def w(a):
        return max(0, t - 1/a) if a else 0
    def f(a):
        return min(t*a, 1)
    total = sum(p[x]*w(p[x]) for x in dst if x not in dst.values())
    total += sum(p[x]*(w(p[y])-w(p[x])) for x, y in dst.items())
    assert total == t - sum(f(p[x]) for x in [1, 3, 6])
    for y in set(dst.values()):
        j = [x for x in dst if dst[x] == y]
        term = sum(p[x]*(w(p[y])-w(p[x])) for x in j)
        assert term == sum(f(p[x])-p[x]/p[y]*f(p[y]) for x in j)
        assert 0 <= term <= 1


if __name__ == "__main__":
    hits(8, 15)
    for num in range(1, 501):
        graph(Q(num, 7))
    print("cap checks", 500)
