"""Finite odd-clock and shell identities only. No assumed positive escape."""

from fractions import Fraction

from check_spectrum import slope_table


def odd_return(x):
    t = 3 * x + 1
    gap = (t & -t).bit_length() - 1
    return t >> gap, gap


def sections(y, budget):
    """Every odd inverse word at y with total at most budget."""
    yield y, ()
    for a in range(1, budget + 1):
        z, rem = divmod((y << a) - 1, 3)
        if rem == 0:
            assert z > 0 and z % 2 == 1
            for x, gaps in sections(z, budget - a):
                yield x, gaps + (a,)


def in_octave(val, n):
    return 2**n <= val < 2**(n + 1)


def test():
    budget = 18
    floors = slope_table(budget)
    count, cuts, nonzero = 0, set(), 0
    for target in (5, 7, 11, 17, 19, 23, 31):
        x = target
        for _ in range(512):
            if x == 1:
                break
            x, _ = odd_return(x)
        assert x == 1  # In particular the chosen target is not periodic.
        seen = set()
        for x, gaps in sections(target, budget):
            assert x not in seen
            seen.add(x)
            count += 1
            # The finite corrected height stops at this nonperiodic target.
            height = Fraction((1 << sum(gaps)) * target, 3**len(gaps))
            v = x / height
            assert 0 < v <= 1
            if gaps:
                assert odd_return(4 * x + 1) == (odd_return(x)[0], gaps[0] + 2)
            states, clocks = [x], [0]
            d = 0
            for i, a in enumerate(gaps, 1):
                z, b = odd_return(states[-1])
                assert b == a
                states.append(z)
                clocks.append(clocks[-1] + a)
                if clocks[i] - clocks[d] > floors[i - d]:
                    d = i
            assert states[-1] == target
            assert all(clocks[d] - clocks[i] > floors[d - i] for i in range(d))
            assert all(clocks[i] - clocks[d] <= floors[i - d]
                       for i in range(d + 1, len(gaps) + 1))
            cuts.add((target, states[d]))
            nonzero += 0 < d < len(gaps)
            hz = Fraction((1 << (clocks[-1] - clocks[d])) * target,
                          3**(len(gaps) - d))
            zoff = sum((Fraction(3**i, 1 << (clocks[d] - clocks[d - i - 1]))
                        for i in range(d)), Fraction(0))
            assert height == Fraction(2**clocks[d], 3**d) * hz
            assert v == (states[d] - zoff) / hz
            # Exactly one dyadic lift of a fixed positive ratio lands
            # in each half-open octave, including boundary values.
            n = x.bit_length() - 1
            assert sum(in_octave(v * height * Fraction(2)**a, n)
                       for a in range(-2, 3)) == 1
    assert nonzero > 0
    print("sections", count, "target-cut pairs", len(cuts),
          "strictly interior cuts", nonzero)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    test()
