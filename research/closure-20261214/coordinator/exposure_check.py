"""Verify the integer partition of waiting times before taking densities."""
from collections import Counter
from minimum_check import step


def stop(x, bound):
    for i in range(10000):
        if x <= bound:
            return i, x
        x = step(x)
    raise ArithmeticError("sample exceeded cap")


def verify(A, B, M):
    # Work on the same finite starts at every floor.
    visits, landings, at = Counter(), Counter(), Counter()
    for x in range(A+1, M+1):
        n, y = stop(x, A)
        m, z = stop(x, B)
        t, w = stop(y, B)
        assert z == w and m == n+t
        landings[y] += 1
        remaining = t
        low = y
        while remaining:
            visits[low] += 1
            remaining -= 1
            y = step(y)
            if y < low:
                at[low] += 1
            low = min(low, y)
        assert low == z
    assert sum(visits.values()) == sum(c*stop(y, B)[0] for y, c in landings.items())
    assert all(visits[y] == c*stop(y, y-1)[0] for y, c in at.items())
    assert set(at) == set(visits)
    print("A B starts visited-records waiting-dates", A, B, M-A, len(at), sum(visits.values()))


if __name__ == "__main__":
    for high, low in [(1024, 10), (1599, 1000), (10219, 1023)]:
        verify(high, low, high+10000)
