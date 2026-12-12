"""Finite word checks for WEAK_DESCENT.md. No external dependencies."""

from itertools import product


def heights(word):
    u = [0]
    for bit in word:
        u.append(u[-1] + 2 * bit - 1)
    return u


def contacts(word, d):
    dist = d
    n = 0
    for bit in word:
        if bit:
            dist += 1
        else:
            dist = max(0, dist - 1)
            n += int(dist == 0)
    return dist, n


def first_up(word):
    u = heights(word)
    return bool(word) and u[-1] == 1 and min(u[1:]) > 0


def first_weak(word):
    u = heights(word)
    return bool(word) and u[-1] <= 0 and min(u[1:-1], default=1) > 0


def numerator_at_one(word):
    p, q = 1, 1
    for bit in word:
        p = 3 * p + q if bit else p
        q *= 2
    return p, q


def word_checks():
    cuts = cells = primitive = guards = 0
    for n in range(1, 16):
        for word in product((0, 1), repeat=n):
            u = heights(word)
            for d in (0, 1, 2, 5, n):
                dist, nc = contacts(word, d)
                runmin = -d
                expected = 0
                for height in u[1:]:
                    runmin = min(runmin, height)
                    expected += int(height == runmin)
                assert (dist, nc) == (u[-1] - runmin, expected)
                cells += 1
            w = first_weak(word)
            assert w == (contacts(word, 0) == (0, 1))
            if w and n >= 4:
                a, b = numerator_at_one(word)
                assert 8 * a <= 7 * b
                primitive += 1
            multiplicity = sum(
                first_up(word[:k]) and first_weak(word[k:]) for k in range(1, n)
            )
            assert int(w) + int(first_up(word)) - multiplicity == int(n == 1)
            cuts += multiplicity
            for k in range(n - 4):
                if word[k:k+5] == (1, 1, 0, 1, 1):
                    other = word[:k] + (1, 1, 1, 0, 1) + word[k+5:]
                    for d in (0, 1, 2, 5, n):
                        assert contacts(word, d) == contacts(other, d)
                    guards += 1
    assert contacts((1, 1, 0), 0) != contacts((1, 0, 1), 0)
    print(f"{cells} counters, {cuts} products, {primitive} primitive bounds, {guards} swaps")


def finite_orbit():
    x, u, clock = 27, 0, 0
    while x != 1 and clock < 71:
        e = x % 2
        x = (3**e * x + e) // 2
        u += 2*e - 1
        assert u > 0
        clock += 1
    assert (x, u, clock) == (1, 12, 70)
    # The remaining departures alternate 1 and 0 forever.
    print(f"27 reaches 1 at shortcut {clock} with level {u} and no weak contact")


if __name__ == "__main__":
    word_checks()
    finite_orbit()
