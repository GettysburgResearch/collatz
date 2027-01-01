"""Finite identities in TimeAverage. Only small examples, no limiting assertions."""
from collections import Counter
from itertools import product
from check_curves import trace, curve


def path(x, a, n):
    out = [x]
    for _ in range(n):
        x = (a*x+1)//2 if x % 2 else x//2
        out.append(x)
    return out


def mask_check():
    # Use a=5 too, with a genuine extra cycle through 13.
    assert path(13, 5, 7)[-1] == 13
    count = errors = repeats = 0
    for p in (5, 7, 11, 13, 17, 19, 23, 29, 31):
        label = {r: trace(p, curve(r)) if r % 3
                 else trace(p, curve(r+p if (r+p) % 3 else r+2*p))
                 for r in range(3, p)}
        for x, a in product(range(1, 101), (3, 5)):
            previous, seen = set(), set()
            for y in path(x, a, 30):
                first, good = y not in previous, y % p not in seen
                raw = label.get(y % p, 0) if good else 0
                if not first:
                    assert not good and raw == 0
                    repeats += 1
                if y % 3 and y >= 3 and first:
                    expected = trace(p, curve(y))
                    count += 1
                    if raw != expected:
                        assert raw == 0
                        assert (y % p <= 2 or any((y-z) % p == 0 for z in previous))
                        errors += 1
                previous.add(y)
                seen.add(y % p)
    assert repeats and errors
    return count, errors, repeats


def dot(u, v):
    return sum(a*b for a, b in zip(u, v))


def moments():
    # A discrete law with the first four moments of the centered trace.
    # Use integer values twice as large in variance (multiply by sqrt(2)).
    count = 0
    for a in (3, 5):
        rows = []
        for n in range(10):
            b = Counter()
            for x in range(1, 301):
                *before, y = path(x, a, n)
                if y not in before and y >= 3 and y % 3:
                    b[y] += 1
            rows.append(tuple(b[k] for k in (4, 5, 7, 13, 17)))
        samples = list(product((-2, 0, 0, 2), repeat=5))
        for u, v in product(rows, repeat=2):
            sq = [(dot(u, z)**2, dot(v, z)**2) for z in samples]
            assert sum(x for x, y in sq) == len(sq)*2*dot(u, u)
            fourth = dot(u, u)*dot(v, v)+2*dot(u, v)**2-sum(
                x*x*y*y for x, y in zip(u, v))
            assert sum(x*y for x, y in sq) == len(sq)*4*fourth
            count += 1
    return count


if __name__ == "__main__":
    print("mask checks, discrepancies accounted for, true repeats:", *mask_check())
    print("mixed fourth moments:", moments())
