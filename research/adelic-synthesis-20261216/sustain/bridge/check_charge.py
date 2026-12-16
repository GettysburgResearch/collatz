"""Finite exact checks for SOURCE.md, CHARGE.md and TRACE.md.

All probability coefficients of clock s are multiplied by 2**s.
There is no asymptotic or infinite-orbit check.
"""
from collections import Counter
from math import comb


def word_counts(depth, max_sum, modulus):
    """Tabulate the reversed words, retaining the lift of each affine offset."""
    previous = [Counter() for _ in range(max_sum + 1)]
    previous[0][0] = 1
    yield previous
    for j in range(depth):
        current = [Counter() for _ in previous]
        for s, counts in enumerate(previous):
            for t in range(s + 1, max_sum + 1):
                term = 3**j * pow(2, -t, modulus)
                for w, count in counts.items():
                    current[t][(w + term) % modulus] += count
        yield current
        previous = current


def check_deconvolution(counts, modulus):
    tests = 0
    for j, (before, after) in enumerate(zip(counts, counts[1:])):
        for s in range(len(before) - 1):
            assert sum(before[s].values()) == free_words(j, s)
            shift = 3**j * pow(2, -s, modulus)
            next_shift = 3**j * pow(2, -s-1, modulus)
            for w in range(modulus):
                restored = (after[s+1][(w + next_shift) % modulus]
                            - after[s][(w + shift) % modulus])
                assert restored == before[s][w]
                tests += 1
    return tests


def free_words(n, s):
    if n == 0:
        return int(s == 0)
    return comb(s-1, n-1) if s >= n else 0


def direct_ordinary_scan(launch_bound, max_odd, max_clock, max_target):
    """Independent positive-integer scan, without word construction."""
    counts = Counter()
    for launch in range(1, launch_bound + 1, 2):
        x = launch
        s = 0
        for n in range(max_odd + 1):
            if s > max_clock:
                break
            if x <= max_target:
                counts[n, s, x, launch % 9] += 1
            y = 3*x + 1
            a = (y & -y).bit_length() - 1
            x = y >> a
            s += a
    return counts


def project(counts, m):
    out = []
    for table in counts:
        reduced = Counter()
        for y, count in table.items():
            reduced[y % m] += count
        out.append(reduced)
    return out


def check_lifts_and_charges(counts, max_target, launch_bound):
    last = len(counts) - 3
    max_clock = len(counts[0]) - 1
    direct = direct_ordinary_scan(launch_bound, last, max_clock, max_target)
    projected = {}
    for n in range(last+1):
        for r in (0, 2):
            projected[n, r] = project(counts[n], 3**(n+r))
    lift_tests = charge_tests = trace_tests = 0
    for z in range(1, max_target+1, 2):
        q = [[3**n * projected[n, 0][s][z % 3**n]
              for s in range(max_clock+1)] for n in range(last+1)]
        d = [[0] * (max_clock+1) for _ in range(last)]
        for n in range(last+1):
            for s in range(max_clock+1):
                modulus = 3**(n+2)
                lifted = [projected[n, 2][s][
                    (z - 3**n * pow(2, -s, modulus) * b) % modulus]
                          for b in range(9)]
                assert 3**n * sum(lifted) == q[n][s]
                # A complete launch bound follows from x <= 2**s*z/3**n.
                if 2**s*z <= 3**n * launch_bound:
                    for b in range(9):
                        assert direct[n, s, z, b] == lifted[b]
                        lift_tests += 1
                if n == last:
                    continue
                for t in range(s+1, max_clock+1):
                    a = t - s
                    d[n][t] += 3**n * sum(
                        count * (3 * int(2**a * b % 3 == 1) - 1)
                        for b, count in enumerate(lifted))
            if n < last:
                for s in range(max_clock+1):
                    assert d[n][s] == q[n+1][s] - sum(q[n][:s])
                    charge_tests += 1
        for n in range(last+1):
            for s in range(max_clock+1):
                traced = free_words(n, s) + sum(
                    d[j][r] * free_words(n-j-1, s-r)
                    for j in range(n) for r in range(s+1))
                assert traced == q[n][s]
                trace_tests += 1
    return lift_tests, charge_tests, trace_tests


if __name__ == "__main__":
    depth, max_clock = 8, 18
    modulus = 3**depth
    word_tables = list(word_counts(depth, max_clock, modulus))
    print("deconvolution coefficients", check_deconvolution(word_tables, modulus))
    print("ordinary source cells, signed clock differences, reconstructed clocks",
          *check_lifts_and_charges(word_tables, 127, 2**17))
