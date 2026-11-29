"""Exact finite controls for the ordinary product's raw and odd clocks."""

from collections import Counter
from functools import cache
from itertools import product


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


@cache
def first_one(n):
    if n == 1:
        return 0, 0
    t, k = first_one(step(n))
    return t + 1, k + n % 2


def direct_tests(p, q):
    s, a = first_one(p)
    t, b = first_one(q)
    u, k = first_one(p * q)
    first = s + t
    # Once on {1,2}, two further steps add exactly one odd departure.
    stop = max(first, u) + 2
    z, j = p * q, 0
    witnessed = set()
    for h in range(stop + 1):
        if h == first:
            negative = j < a + b
            if h >= u:
                assert j == k + (h - u + 1) // 2
        if h >= first and (h - first) % 2 == 0 and j == a + b + (h - first) // 2:
            witnessed.add(z)
        j += z % 2
        z = step(z)
    # Independently enumerate both standard endpoint phases after the
    # product's first visit. The allowed total factor laps must be integral.
    late = set()
    dt, dk = u - first, k - a - b
    for r, kr in [(0, 0), (1, 1)]:
        if dt - 2 * dk == 2 * kr - r:
            h = max(0, -dk - kr)
            laps = dk + h + kr
            assert laps >= 0 and dt + 2 * h + r == 2 * laps
            late.add(1 + r)
    assert witnessed.intersection({1, 2}) == late
    return negative, witnessed


def check_ordinary(bound):
    frequencies = Counter()
    sample = None
    for q in range(1, bound + 1):
        for p in range(1, q + 1):
            negative, ends = direct_tests(p, q)
            frequencies["pairs"] += 1
            frequencies["negative"] += negative
            frequencies["witness"] += bool(ends)
            for value in ends:
                frequencies[f"endpoint_{value}"] += 1
            if 2 in ends and sample is None:
                sample = (p, q)
    print("ordinary pairs 1 <= p <= q <=", bound, dict(sorted(frequencies.items())))
    print("first matched witness with product endpoint 2", sample)


def check_schedules():
    mag = 100_000
    dts = {mag: (3**mag).bit_length() - 1, -mag: -(3**mag).bit_length()}
    words = comparisons = sign_cases = 0
    for u in range(2, 14):
        for word in product(range(2), repeat=u):
            k = sum(word)
            displacement = 2 * k - u
            if displacement <= 0 or 3**k >= 2**u:
                continue
            words += 1
            prefixes = [0]
            for x in word:
                prefixes.append(prefixes[-1] + x)
            phases = [2 * kr - r for r, kr in enumerate(prefixes[:-1])]
            assert set(range(displacement)) <= set(phases)
            for dk, dt in dts.items():
                for offset in range(-2, 3):
                    sign_cases += 1
                    possible = False
                    for r, kr in enumerate(prefixes[:-1]):
                        num = dt + offset - 2 * dk + r - 2 * kr
                        if num % displacement:
                            continue
                        h = num // displacement
                        laps = dk + k * h + kr
                        assert dt + offset + u * h + r == 2 * laps
                        possible |= min(h, laps) >= 0
                    assert possible == (dk < 0)
            for h in (-2, -1, 0, 1, 2):
                for r, kr in enumerate(prefixes[:-1]):
                    dk = 2 * r - 3
                    laps = dk + k * h + kr
                    dt = 2 * laps - u * h - r
                    assert displacement * h == dt - 2 * dk + r - 2 * kr
                    comparisons += 1
    print("abstract additional-lap schedule words", words)
    print("cleared clock identities", comparisons, "signed phase feasibility cases", sign_cases)


if __name__ == "__main__":
    check_schedules()
    check_ordinary(500)
