"""Recreate the finite examples in PR 252 and test the stronger simultaneous run."""
from collections import Counter
from clock import history, run


def minimum(v, dates):
    """The positive inverse tree. Include multiples of three and every earlier time."""
    best, layer = v, [v]
    for _ in range(dates):
        layer = [2*x for x in layer] + [(2*x-1)//3 for x in layer if x % 3 == 2]
        best = min(best, min(layer))
    return best


def check(r, m, limit):
    out = Counter()
    for u in range(3, limit+1, 3):
        v, q = run(3**r*u-1, m)
        if v % 2 == 0:
            continue
        h = max(i for i in range(r+1) if run(3**(r-i)*u-1, m) == (v, q+i))
        R = r-h
        y = (u << R)-1
        if R < 2 or y % 9 != 5:
            continue
        floor = minimum(v, m)
        if floor <= y or floor < m or (floor + m*(3**R*u))*3**R >= floor*4**R:
            continue
        t, count = R+m, r+q
        assert run(y, t) == (v, count)
        assert (v << t) < 3**count*(y+2)
        pred = (8*y-1)//3
        # Compute the unrestricted optimum by the separate single-clock algorithm.
        ends = list(history(v, t+3))[t:]
        for i, x in enumerate([y, 2*y, 4*y, pred]):
            c = count + (i == 3)
            assert ends[i][:2] == (x, c)
            assert run(x, t+i) == (v, c)
        out[h] += 1
        if r == 22 and u == 120:
            print("example", y, v, list(zip(range(t, t+4), ends)))
    print("family", r, m, sum(out.values()), sorted(out.items()))
    return sum(out.values())


def small():
    """Test promotion without the signed construction. Include non-growing paths."""
    count = 0
    for t in range(13):
        for y in range(5, 2049, 18):
            v, q = run(y, t)
            if (v << t) >= 3**q*(y+3):
                continue
            layer = [(v, 0)]
            for _ in range(t):
                layer = ([(2*x, a) for x, a in layer]
                         + [((2*x-1)//3, a+1) for x, a in layer if x % 9 in (2, 8)])
            if any(a <= q and x*3**a < y*3**q for x, a in layer):
                continue
            assert max(a for x, a in layer) == q
            ends = list(history(v, t+3))[t:]
            assert [x for x, a, j in ends] == [y, 2*y, 4*y, (8*y-1)//3]
            count += 1
    print("small promotions", count)


if __name__ == "__main__":
    small()
    assert [check(22, 28, 300), check(32, 18, 3000), check(40, 24, 3000)] == [6, 168, 163]
