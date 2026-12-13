"""Finite identities behind CHECKPOINTS, with integer-scaled weights."""

from collections import Counter
from itertools import accumulate, product


def histories(j, cut, marks):
    """Tables at step j for k=cut+1 trit cutoff. Scale D by 2^j."""
    rows = {}
    for bits in product((0, 1), repeat=j):
        h = tuple(sum(bits[:i]) for i in marks if 0 < i < j) + (sum(bits),)
        if h not in rows:
            rows[h] = [0] * 3**cut
        table = rows[h]
        w = bits[max(j - cut, 0):]
        p = 3**sum(w)
        a = 0
        for b in w:
            a = (3**b * a + b) * pow(2, -1, p) % p
        for y in range(a, 3**cut, p):
            table[y] += p
    return rows


def incoming(j, cut, marks):
    """Appending one parity increases the exact remembered suffix by one."""
    before = histories(j, cut, marks)
    after = histories(j + 1, cut + 1, marks)
    seen = Counter()
    computed = {h: [0] * 3**(cut + 1) for h in after}
    for h, table in before.items():
        for b in range(2):
            target = (h if j in marks else h[:-1]) + (h[-1] + b,)
            seen[target, b] += 1
            for z in range(3**(cut + 1)):
                y, rem = divmod(2 * z - b, 3**b)
                if rem == 0:
                    computed[target][z] += 3**b * table[y % len(table)]
    assert all(v == 1 for v in seen.values())
    assert computed == after
    return len(seen)


def clocks(gaps):
    """Verify cut counts and full reconstruction after an arbitrary gap split."""
    totals = list(accumulate(gaps))
    s = totals[-1]
    departures = [s - x for x in totals]
    for v in range(s + 2):
        d = s - v
        c = sum(x <= d for x in totals)
        assert sum(x < v for x in departures) == len(gaps) - c
        for j in range(len(gaps) + 1):
            l = sum(gaps[:j])
            left = sum(x <= d for x in totals[:j])
            right = sum(x <= d - l for x in accumulate(gaps[j:]))
            assert left + right == c
    return s + 2


if __name__ == "__main__":
    edges = sum(incoming(j, cut, marks)
                for j in range(9) for cut in range(4)
                for marks in [(), (1, 2, 4, 6), (2, 3, 4, 5, 7, 8)])
    cuts = sum(clocks(g) for g in product(range(1, 4), repeat=6))
    print("Distinct marked incoming branches:", edges, "| gap cuts:", cuts)
