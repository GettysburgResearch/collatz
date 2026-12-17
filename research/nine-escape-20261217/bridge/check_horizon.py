"""Finite checks for HORIZON.md with short diagnostic windows."""
from math import ceil, floor, log, sqrt
from random import Random

A, B = log(2), log(3)
NU = A - B / 2
RHO = A / B
BETA = RHO - 1e-10
THETA = 1 / 32


def orbit(x, n):
    states, counts, deficits = [x], [0], [0.0]
    for j in range(1, n + 1):
        odd = x & 1
        x = (3 * x + 1) // 2 if odd else x // 2
        counts.append(counts[-1] + odd)
        deficits.append(BETA * j - counts[-1])
        states.append(x)
    return states, counts, deficits


def first_below(states, u):
    return next((i for i, y in enumerate(states) if log(y) <= u), len(states))


def check_one(x, bits, trial):
    states, counts, deficit = orbit(x, bits * 5)
    u = bits * A * (1 - THETA) ** trial
    lower = u * (1 - THETA)
    h, h1 = first_below(states, u), first_below(states, lower)
    if h1 == len(states):
        return "omitted"
    r = max(range(h + 1), key=deficit.__getitem__)
    assert all(deficit[i] < deficit[r] for i in range(r))
    z, lag = states[r], h - r
    assert log(z) >= u - A - 1e-10
    assert all(counts[i] - counts[r] >= BETA * (i - r) for i in range(r, h + 1))
    assert log(z) <= u + A * lag + 1e-10
    d = floor(log(z) - u)
    assert d >= -1
    if d >= 0:
        s = floor(d / A)
        assert s <= lag and counts[r + s] - counts[r] >= BETA * s

    n0 = THETA * u / NU
    w = 3 * sqrt(u) / 2  # Reduced to observe both tails.
    n = ceil(n0 + w)
    assert r + n < len(states)
    if h1 > h + n:
        deviation = counts[r + n] - counts[r] - n / 2
        if d <= NU * w / 2:
            assert deviation >= NU * w / (3 * B)
        return "slow"
    if h1 < h + n0 - w:
        if lag <= w / 3:
            t = h1 - r
            deviation = counts[h1] - counts[r] - t / 2
            assert deviation <= -NU * w / (3 * B)
        return "fast"
    return "central"


def main():
    random = Random(20261217)
    results = {}
    for bits in (768, 1024, 1536):
        for i in range(150):
            x = random.randrange(1 << (bits - 1), 1 << bits)
            tag = check_one(x, bits, i % 6)
            results[tag] = results.get(tag, 0) + 1
    assert results.get("slow", 0) and results.get("fast", 0)
    h = -RHO * log(RHO, 2) - (1 - RHO) * log(1 - RHO, 2)
    assert (h + 1e-10 * log(RHO / (1 - RHO), 2) - .98e-7) / (1 - 1e-7) < h - 2e-9
    print(results)


if __name__ == "__main__":
    main()
