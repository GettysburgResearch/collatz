"""Finite checks for the floor difference in NESTING.md. Standard Python 3."""
from functools import lru_cache


def log_ratio(y, x):
    assert y > 0 and x > 0
    d = y.bit_length() - x.bit_length()
    return d - ((y << max(0, -d)) < (x << max(0, d)))


def image(x, b):
    y = b * x + 1
    a = (y & -y).bit_length() - 1
    return y >> a, a


def below(x, y, b):
    d = y.bit_length() - x.bit_length()
    if d <= 0:
        return False
    r = y - (x << d)
    return r > 0 and b * r + 1 < (1 << d)


@lru_cache(50000)
def crossing(x, y, b):
    assert x != y
    X, a = image(x, b)
    Y, c = image(y, b)
    assert X != Y
    s = int(below(x, y, b)) - int(below(y, x, b))
    assert s == log_ratio(y, x) - log_ratio(Y, X) + a - c
    return s


def path(x, b, length):
    seen = {}
    steps = []
    for i in range(length):
        if x in seen:
            return steps, seen[x]
        seen[x] = i
        steps.append(x)
        x, _ = image(x, b)
    return steps, None


def check_cycle(cycle, b):
    n = len(cycle)
    power = sum(image(x, b)[1] for x in cycle)
    assert b**n < (1 << power)
    crossings = 0
    for q in range(1, n):
        values = [crossing(x, cycle[(i+q) % n], b) for i, x in enumerate(cycle)]
        assert sum(values) == 0
        if any(values):
            crossings += 1
            if (1 << power) < 2*b**n:
                signs = [s for s in values if s]
                assert all(t == -s for s, t in zip(signs, signs[1:]+signs[:1]))
                assert (1 << (power-(b**q).bit_length())) > b**(n-q)
    return crossings


def main():
    if not __debug__:
        raise RuntimeError("Use assertions")
    for b in (3, 5, 7, 9, 11, 13):
        for x in range(1, 256, 2):
            for y in range(x+2, 1024, 2):
                if image(x, b)[0] != image(y, b)[0]:
                    assert crossing(x, y, b) == -crossing(y, x, b)
    checked = set()
    paths = 0
    for b in range(3, 40, 2):
        for x in range(1, 130, 2):
            values, k = path(x, b, 100)
            prefix = [0]
            for z in values:
                prefix.append(prefix[-1] + image(z, b)[1])
            for q in range(1, len(values) - 1):
                end = len(values) - 1 - q
                total = sum(crossing(values[i], values[i+q], b) for i in range(end))
                first = log_ratio(values[q], values[0]) + prefix[q]
                last = log_ratio(values[-1], values[end]) + prefix[-2] - prefix[end]
                assert total == first - last
            paths += 1
            if k is not None:
                cycle = values[k:]
                key = (b, min(cycle))
                if key not in checked:
                    check_cycle(cycle, b)
                    checked.add(key)
    print("Pair tests passed.", paths, "finite paths,", len(checked), "distinct cycles checked.")


if __name__ == "__main__":
    main()
