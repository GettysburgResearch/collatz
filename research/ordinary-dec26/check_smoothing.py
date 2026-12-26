"""Finite checks for Smoothing §§3–4. All comparisons use integers."""

from collections import Counter
from check_translations import word


def groups(n):
    m = 1 << n
    j = n // 2
    counts = Counter()
    labels = set()
    matches = 0
    for x in range(m):
        y, q, d = word(x, n)
        counts[q, x % 2] += 1
        labels.add((q, d))
        early = word(x, j)[:2]
        for h in (2, 6):
            z = (x - h) % m
            assert z % 2 == x % 2
            if word(x - h, j)[:2] != early:
                continue
            y2, q2, d2 = word(x - h, n)
            assert (y2, q2, d2) == (y, q, d + h * 3**q)
            assert word(z, n)[1:] == (q2, d2)
            matches += 1
    # At one grade the trit cosets or the real intervals are disjoint
    # for different numerator labels.
    assert len(labels) == m
    return counts, matches


def crossings(all_counts, exponent, b):
    grade = max(0, b - 1)
    threshold = 1 << (exponent + 6)

    def active(n, q):
        return int(q >= grade and (1 << n) >= threshold * 3**q)

    total = 0
    signs = Counter()
    for n, counts in enumerate(all_counts, 1):
        total *= 2
        target = 0
        for (q, e), size in counts.items():
            target += active(n, q) * size
            diff = active(n, q) - active(n - 1, q - e)
            if not diff:
                continue
            total += size * diff
            if q - e < grade:
                assert diff == e == 1 and q == b - 1
                h = 2
                assert h * 3**q % 3**b
                assert 32 * (1 << exponent) * h * 3**q <= (1 << n)
                signs['ternary'] += 1
            else:
                h = 6
                assert h * 3**q % 3**b == 0
                scaled = (1 << exponent) * h * 3**q
                assert 32 * scaled <= 6 * (1 << n) <= 128 * scaled
                signs['up' if diff > 0 else 'down'] += 1
        assert total == target
    return signs


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Please run with assertions enabled')
    data = [groups(n) for n in range(1, 17)]
    all_counts, successes = zip(*data)
    signs = Counter()
    for exponent in range(11):
        for b in range(13):
            signs.update(crossings(all_counts, exponent, b))
    assert all(signs[name] > 0 for name in ('ternary', 'up', 'down'))
    print(sum(successes), 'matched shifts, crossing groups', dict(signs))
