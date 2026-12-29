"""Exact bounded checks of the trit and record identities in Trit.md."""

from fractions import Fraction as Q
from functools import lru_cache


@lru_cache(None)
def density(n):
    """Integrate each unrestricted geometric tail using the order of two."""
    if n == 0:
        return (Q(1),)
    depth = 3**n
    period = 2 * depth // 3
    previous = density(n - 1)
    powers = tuple(pow(2, a, depth) for a in range(1, period + 1))
    result = []
    for y in range(depth):
        total = Q()
        for a, power in enumerate(powers, 1):
            v = (power * y - 1) % depth
            if v % 3 == 0:
                total += previous[v // 3] * (1 << (period - a))
        result.append(3 * total / ((1 << period) - 1))
    assert sum(result) == depth
    assert max(result) <= 2**n
    return tuple(result)


@lru_cache(None)
def barrier(n):
    """Remove each finite first failure followed by an unrestricted tail."""
    depth = 3**n
    row = list(density(n))
    max_total = (7 * n - 1) // 4

    def visit(i, total, offset):
        if 4 * total < 7 * i:
            mod = 3**i
            tail = density(n - i)
            for y in range(offset % mod, depth, mod):
                x = ((y - offset) // mod) * (1 << total)
                row[y] -= Q(mod, 1 << total) * tail[x % len(tail)]
            return
        if i < n:
            for s in range(total + 1, max_total + 1):
                visit(i + 1, s, offset + 3**i * pow(2, -s, depth))

    visit(0, 0, 0)
    assert min(row) >= 0
    return tuple(row)


def table(n, end):
    row = density(n)
    return [row[y % len(row)] / y for y in range(1, end, 2)]


def records(n, end, changes):
    """Instead enumerate ordinary strict forward prefixes through level n."""
    values = [Q()] * (end // 2)
    # With B_d < 7d/4 and S^d x < end, x < end*(2^(7/4)/3)^d.
    bound = end * (1 << ((7 * n + 3) // 4)) // (3**n)
    for x in range(1, bound + 1, 2):
        y, total = x, 0
        for d in range(n + 1):
            if d and 4 * total >= 7 * d:
                break
            if y < end:
                j = n - d
                h = barrier(j)[x % (3**j)]
                if changes and j:
                    h -= barrier(j - 1)[x % (3**(j - 1))]
                values[y // 2] += h * Q(3**d, (1 << total) * y)
            v = 3 * y + 1
            g = (v & -v).bit_length() - 1
            y, total = v >> g, total + g
    return values


def compare(n):
    end = 2 * 3**n
    old, new = table(n - 1, end), table(n, end)
    assert new == records(n, end, False)
    delta = [b - a for a, b in zip(old, new)]
    assert delta == records(n, end, True)
    events = {}
    for heights, mark in ((old, -1), (new, 1)):
        for t in heights:
            events[t] = events.get(t, 0) + mark
    high = max(events)
    d = 0
    pos = neg = change = Q()
    for t in sorted(events, reverse=True):
        pos += max(d, 0) * (high - t)
        neg += max(-d, 0) * (high - t)
        change += d * (min(high, high**2) - min(t, t**2))
        d += events[t]
        high = t
    assert high == d == 0
    assert pos - neg == sum(delta)
    assert pos + neg == sum(abs(a - b) for a, b in zip(sorted(old), sorted(new)))
    assert pos + neg <= sum(map(abs, delta))
    assert change == sum(min(b, b**2) - min(a, a**2) for a, b in zip(old, new))
    print(n, len(old), *(f"{float(v):.9f}" for v in (pos, neg, change)))


if __name__ == "__main__":
    print("depth labels sorted_gain sorted_loss capped_change")
    for depth in range(1, 7):
        compare(depth)
