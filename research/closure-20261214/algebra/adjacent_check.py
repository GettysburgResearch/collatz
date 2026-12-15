"""Finite identities for ADJACENT.md using exact arithmetic.

The synthetic lap data are only for testing the quotient arithmetic.
"""

from collections import Counter, defaultdict
from fractions import Fraction

from pair_spectrum import law, trajectory_rows


def check_additions():
    rows, _ = trajectory_rows(limit=512, dates=12)
    for current, following in zip(rows, rows[1:]):
        sites = {(z // 2 if not z & 1 else (3 * z + 1) // 2, k + (z & 1))
                 for z, k in current}
        for y, k in sites:
            if y < 3:
                continue
            value = current.get((2 * y, k), 0)
            if y % 3 == 2:
                value += current.get(((2 * y - 1) // 3, k - 1), 0)
            assert following.get((y, k), 0) == value


def check_phase(length, q, scaled):
    tested = 0

    def rep(l, k):
        lap, remainder = divmod(l, length)
        return remainder, k + q * lap

    for lu in range(length):
        for d, a in [(0, 0), (2, 1), (3 * length + 1, 4)]:
            bu = -lu
            by_packets = Counter()
            by_phases = Counter()
            for s in range(3 * length):
                # Multiply every coefficient at time s by 2^(3L).
                for k, value in scaled[s].items():
                    by_packets[rep(lu - d - s, bu + a + k)] += value
                    tested += 1
            for l in range(length):
                b = (lu - d - l) % length
                j = (l - lu + d + b) // length
                for i in range(3):
                    for k, value in scaled[b + i * length].items():
                        by_phases[l, k - i * q + bu + a - q * j] += value
            assert by_packets == by_phases
    return tested


def check_polarization():
    # Polarization, including the terminal term at a finite horizon.
    h_laws = [law(n) for n in range(28)]

    def interval_sum(n, h, b):
        row = defaultdict(Fraction)
        for k, p in h_laws[n].items():
            for i in range(h):
                row[k + b - i] += p
        return row

    def inner(x, y):
        return sum(p * y.get(k, 0) for k, p in x.items())

    def diff(n, h, b):
        row = defaultdict(Fraction)
        for k, p in h_laws[n].items():
            row[k + b - h] += p
            row[k + b] -= p
        return row

    for d in range(5):
        for shift in range(-4, 5, 2):
            for h in (1, 3, 6):
                accumulated = sum(inner(diff(s + d, h, shift), diff(s, h, 0))
                                  for s in range(12))
                initial = sum(p * max(0, h - abs(shift + j))
                              for j, p in h_laws[d].items())
                end = inner(interval_sum(12 + d, h, shift), interval_sum(12, h, 0))
                assert accumulated == 4 * (initial - end)


if __name__ == "__main__":
    check_additions()
    check_polarization()
    count = 0
    for length in range(3, 13):
        scaled = [{k: int(p * (1 << (3 * length))) for k, p in law(s).items()}
                  for s in range(3 * length)]
        for q in range(length // 2 + 1, length):
            count += check_phase(length, q, scaled)
    print("additions and polarization passed, phase labels", count)

