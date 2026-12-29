"""Bounded diagnostics for Exact §§2–5, independent of the analytic estimates."""

from itertools import combinations
from math import comb, log2
from collections import Counter


def shortcut(x):
    return (3*x+1)//2 if x % 2 else x//2


def itinerary(w, t):
    odds = []
    states = [w]
    raw = [w]
    for i in range(t):
        if w % 2:
            odds.append(t - i)
            raw.append(3*w + 1)
        w = shortcut(w)
        states.append(w)
        raw.append(w)
    return tuple(reversed(odds)), states, raw


def check_integral():
    schedules = representatives = bands = 0
    for t in range(1, 14):
        for n in range(1, t+1):
            row = Counter()
            size = 3**n
            for pos in combinations(range(1, t+1), n):
                k = sum(3**i * 2**(t-j) for i, j in enumerate(pos))
                least = k * pow(2**t, -1, size) % size
                assert least % 3
                row[least] += 1
                schedules += 1
                for y in (least, least+size):
                    w, rem = divmod(y * 2**t - k, size)
                    assert rem == 0 and w > 0
                    actual, states, raw = itinerary(w, t)
                    assert actual == pos and states[-1] == raw[-1] == y
                    assert len(raw) == 1 + t + n
                    representatives += 1
            assert sum(row.values()) == comb(t, n)
            for r in range(t+1):
                cnt = sum(sum(3**i * 2**(t-j) for i, j in enumerate(pos))
                          <= 2**(t-r) for pos in combinations(range(1, t+1), n))
                assert cnt <= comb(t-r+1, n)
                bands += 1
    print(schedules, "schedules,", representatives, "integer lifts,", bands, "band rows")


def check_gate():
    tested = excluded = 0
    for y in range(1, 1001):
        if y % 3 == 0:
            continue
        forward = {y}
        x = y
        for _ in range(1000):
            x = shortcut(x)
            if x in forward:
                break
            forward.add(x)
        else:
            raise AssertionError("orbit not exhausted in diagnostic range")
        for start in range(1, 23):
            choices = []
            for g in range(start, start+6):
                z, r = divmod(2**g * y - 1, 3)
                if r == 0 and z % 3:
                    choices.append((g, z))
            assert len(choices) == 2
            excluded += sum(z in forward for _, z in choices)
            keep = [(g, z) for g, z in choices if z not in forward]
            assert keep
            for g, z in keep:
                for j in range(1, 7):
                    w, rem = divmod(2**j*z-1, 3)
                    if rem:
                        continue
                    pos, states, raw = itinerary(w, g+j)
                    assert pos == (g, g+j)
                    assert states.index(y) == g+j
                    assert raw.index(y) == g+j+2
                    tested += 1
    print(tested, "first visits,", excluded, "discarded cycle gates")


def check_placement():
    tested = 0
    for k in range(5000):
        # Check placement inside a reduced interval even with a 1/16 loss.
        for i in range(9):
            n = k + i
            t = int(n*log2(3)) + 1
            if 0.25 <= t-n*log2(3) <= 0.75:
                assert 15 * 2**t >= 16 * 3**n and 2**t < 2 * 3**n
                tested += 1
                break
        else:
            raise AssertionError(k)
    print(tested, "rotation placements")


if __name__ == "__main__":
    check_integral()
    check_gate()
    check_placement()
