"""Finite checks of EXPONENTS.md. Uses ordinary arithmetic and exact residues."""


def move(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def check_siblings(limit=4096, lifts=3):
    # At each raw time group all starts by the actual endpoint and count.
    ceiling = limit << lifts
    state = list(range(ceiling))
    grade = [0] * ceiling
    tests = successes = 0
    for raw in range(1, limit.bit_length() + lifts + 8):
        smallest = {}
        for n in range(1, ceiling):
            grade[n] += state[n] & 1
            state[n] = move(state[n])
            smallest.setdefault((state[n], grade[n]), n)
        for x in range(1, limit, 2):
            k = ((x + 1) & -(x + 1)).bit_length() - 1
            # Index p compares the lifted start to the entire smaller range.
            for p in range(lifts + 1):
                native = raw - p
                y = x << p
                evens = native - grade[y]
                if native < k or 3 * evens > k:
                    continue
                target = (state[y], grade[y])
                found = smallest[target] < y
                assert found == any(
                    (state[z], grade[z]) == target
                    for s in range(1, evens + 1)
                    for z in [(x + 1 - (1 << s)) << p]
                )
                tests += 1
                successes += found
    return tests, successes


def pilot(h, s):
    """Return numerator n and grade q, denominator 3**max(s-q,0)."""
    n = -3**s - 5
    q = 0
    for _ in range(h):
        if n & 1:
            n = (n + 3 ** (s - 1 - q)) // 2 if q < s else move(n)
            q += 1
        else:
            n //= 2
    return n, q


def check_pilots():
    for h in range(4, 129):
        assert pilot(h, 0) == (-1, h - 3)
        assert pilot(h, 1) == (0, 1)
        assert pilot(h, 2) == (0, 2)
        for s in range(3, 129):
            n, q = pilot(h, s)
            g = h - 3 + s - q
            assert g > 0
            if s == 3 and h >= 11:
                assert g == (h + 5) // 2
            if s % 2 == 0:
                assert pilot(h, s - 1) == (n, q - 1)
            if g < h:
                assert 27 * 2**h * 3**g * n >= 256 * 3 ** (h + max(0, s - q))


def certificate(k, h):
    """Counted meetings with all gaps 1..h by k+h+h². Never build 2**k."""
    assert k > 3 * (h * h + 3)
    t = h * h
    precision = 1 << (h + t)
    # v represents 3**k modulo BOTH 2**(h+t) and 3**h.
    # Every v / 3**s is therefore exact on the required binary digits.
    v = 3**h * pow(3, k - h, precision)
    assert v % precision == pow(3, k, precision)
    assert (v + 5) % (1 << (h + 1)) == 1 << h
    state = [v // 3**s - 1 for s in range(h + 1)]
    grade = [-s for s in range(h + 1)]
    dates = [None] * h
    for step in range(1, t + h + 1):
        for s in range(h + 1):
            grade[s] += state[s] & 1
            state[s] = move(state[s])
            if step == h:
                n, q = pilot(h, s)
                assert grade[s] == q - s
                m = (v + 5) >> h
                assert state[s] * 3 ** max(s - q, 0) == n + m * 3 ** max(q - s, 0)
            if (s and dates[s - 1] is None and grade[s] == grade[0]
                    and state[s] == state[0]):
                dates[s - 1] = step - h
        if all(d is not None for d in dates):
            break
    assert None not in dates
    return min(dates), max(dates)


if __name__ == "__main__":
    print("ordinary lift comparisons and successes", check_siblings())
    check_pilots()
    print("pilots through h = s = 128 passed")
    for k, h, expected in [
        (47610084619, 32, (335, 984)),
        (311539574540146851083, 64, (2194, 2879)),
    ]:
        observed = certificate(k, h)
        assert observed == expected
        print("k, h, first and last merger past k+h", k, h, *observed)
