"""Exact finite checks for READOUT.md and ADDRESS.md.

The small-data clock and entropy tables are finite empirical distributions.
The clock bounds in the text are asymptotic and do not follow from this test.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from math import log

from check_entrance import step

if not __debug__:
    raise RuntimeError("Run without -O so the checks are active")


def descent(x, n):
    t = q = 0
    while x > n:
        q += x % 2
        t += 1
        x = step(x)
    return t, q, x


def observation(u, M, N):
    d, q, v = descent(u, N)
    # Reconstruct q from d, v. The grade can be found by integer comparisons.
    upper = v << d
    scale = 1
    k = 0
    while 3*upper > 4*M*scale:
        scale *= 3
        k += 1
    assert k == q and M*scale < 2*upper and u*scale <= upper
    assert k == 0 or 3*upper > 4*M*(scale//3)
    # Recover u from the upper estimate and a modulus exceeding the error.
    for m in (7, 19, 64, 243):
        if upper-u*scale < m*scale:
            guess = upper//scale
            assert guess-(guess-u % m) % m == u
    return d, v


def entropy(counts):
    total = sum(counts.values())
    return sum(k*log(total/k) for k in counts.values())/total


def group(counts, fn):
    rows = defaultdict(Counter)
    for y, n in counts.items():
        rows[fn(y)][y] += n
    marg = Counter({key:sum(row.values()) for key, row in rows.items()})
    return marg, rows


def conditional(rows):
    total = sum(sum(row.values()) for row in rows.values())
    return sum(sum(row.values())*entropy(row) for row in rows.values())/total


def risk(rows, values):
    # Exact squared loss against the best real predictor under this finite table.
    result = Fraction(0)
    for row in rows.values():
        total = sum(row.values())
        first = sum(n*values[y] for y, n in row.items())
        second = sum(n*values[y]**2 for y, n in row.items())
        result += second-Fraction(first**2, total)
    return result


def audit(M, N):
    obs = {u:observation(u, M, N) for u in range(M//2+1, M+1)}
    sources = Counter(descent(x, M)[2] for x in range(4*M, 8*M))
    pairs, full = group(sources, obs.get)
    later, coarse = group(sources, lambda u:obs[u][1])
    _, dates = group(pairs, lambda pair:pair[1])
    assert abs(entropy(sources)-entropy(later)-conditional(dates)-conditional(full)) < 1e-10
    assert risk(full, sources) <= risk(coarse, sources)
    for m in (2, 9, 19, 64, 243):
        residues, within = group(sources, lambda u:(obs[u], u % m))
        _, modulo = group(residues, lambda pair:pair[0])
        assert abs(conditional(full)-conditional(within)-conditional(modulo)) < 1e-10
        for row in within.values():
            assert len(row) <= 1+(max(row)-min(row))//m
    for length in (1, 2, 5, 9):
        # At a fixed list size, splitting the observation into more rows
        # cannot decrease the number of correct predictions.
        def coverage(rows):
            return sum(sum(v for _, v in row.most_common(length)) for row in rows.values())
        assert coverage(full) >= coverage(coarse)
    return len(obs), len(pairs)


def shifts():
    checks = 0
    for l in range(5):
        for k in range(4):
            m = 2**l*3**k
            for y in (100000, 123457, 789143):
                table = Counter(((y+a) % 2**l, (2*y+2*a) % 3**k) for a in range(m))
                assert len(table) == m and max(table.values()) == 1
                checks += m
    return checks


if __name__ == "__main__":
    rows = [audit(M, N) for M in (1024, 4097, 8192, 32768)
            for N in (79, 173, 317) if M > 2*N]
    print("Exact clock decodings", sum(a for a, _ in rows),
          "occupied observations", sum(b for _, b in rows))
    print("Mixed residue checks", shifts())
