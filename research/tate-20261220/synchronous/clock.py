"""The one-clock incoming optimization. Python 3.11+, no external packages."""
from functools import lru_cache


def run(x, t):
    q = 0
    for _ in range(t):
        if x % 2:
            x, q = (3*x+1)//2, q+1
        else:
            x //= 2
    return x, q


def odd_pred(y):
    """The unit odd shortcut predecessor, or zero."""
    return (2*y-1)//3 if y % 9 in (2, 8) else 0


def step(v, t, x, q, cap=None):
    """Given winner x at t, update to t+1, returning launch, count, skipped counts."""
    assert v > 0 and v % 3 and x > 0 and x % 3
    best = (2*x, q, 0)
    power, j = 1, 0
    while 3*power <= 2*x and (cap is None or j <= cap):
        z, c = divmod(2*x, 3*power)
        if 0 < c <= power and z % 2 and z % 3:
            if run(z, t+1) == (v, q+j+1):
                best = z, q+j+1, j
        j += 1
        power *= 3
    return best


def history(v, t):
    x, q = v, 0
    yield x, q, 0
    for i in range(t):
        x, q, j = step(v, i, x, q)
        yield x, q, j


@lru_cache(None)
def tree(v, t):
    """Direct inverse recursion to compare with the forward tests."""
    if not t:
        return v, v, 0
    a, b, c = tree(2*v, t-1)
    z = odd_pred(v)
    if not z:
        return a, b, c
    d, e, f = tree(z, t-1)
    assert a != 3*d
    return min((a, b, c), (3*d, e, f+1))


def verify(limit, t):
    counts, example = {}, {}
    checked = 0
    for v in range(1, limit+1):
        if not v % 3:
            continue
        prev = v
        for i, (x, q, j) in enumerate(history(v, t)):
            assert tree(v, i) == (3**q*x, x, q)
            assert run(x, i) == (v, q)
            checked += 1
            if i and j > 0:
                counts[j] = counts.get(j, 0)+1
                example.setdefault(j, (v, i, prev, x, q, 2*prev-3**(j+1)*x))
            prev = x
        if v % 256 == 0:
            tree.cache_clear()
    print("checked", checked)
    for j in sorted(counts):
        print("skip", j, counts[j], *example[j])
    tree.cache_clear()


if __name__ == "__main__":
    verify(8192, 20)
