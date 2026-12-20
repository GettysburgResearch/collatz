"""Finite checks for clock tests, charged Walsh degree and optimal summaries."""
import argparse
from collections import defaultdict
from fractions import Fraction

from check_binary_law import transform
from check_clocks import clocks


def low_count(x, t):
    q = 0
    for _ in range(t):
        q += x & 1
        x = (3*x+1)//2 if x & 1 else x//2
    return q


def empirical_projection(n, t, row, leading):
    """Projection energy on the charged bits, including all free dependence."""
    low = 1 << t
    charged = 1 << (n-t)
    den = 1 << n
    energy = [0]*charged
    scores = defaultdict(int)
    scores_prefix = defaultdict(int)
    for i in range(low):
        a = row[i::low]
        q = low_count(i, t)
        for z, v in enumerate(a):
            x = den + i + (z << t)
            assert q == low_count(x, t)
            prefix = z >> (n-t-leading)
            scores[q, prefix] += v
            scores_prefix[i, prefix] += v
        energy = [e+v*v for e, v in zip(energy, transform(a))]
    hits = sum(v*v for v in row)
    assert sum(energy) == hits*charged
    # Costly degrees use the number of high bits of the full-cube index.
    full = transform(row)
    assert all(sum(v*v for v in full[k*low:(k+1)*low]) == low*energy[k]
               for k in range(charged))
    for r in (2, 4):
        cost = sum(e*(n-t-2*k.bit_count())**r for k, e in enumerate(energy))
        # Enumerate charged toggles through their integer multiplicities.
        counts = {0: 1}
        for _ in range(r):
            nxt = defaultdict(int)
            for mask, multiplicity in counts.items():
                for bit in range(t, n):
                    nxt[mask ^ (1 << bit)] += multiplicity
            counts = nxt
        exact = sum(count*sum(v*row[i ^ mask] for i, v in enumerate(row))
                    for mask, count in counts.items())
        assert cost == exact*charged
    best = sum(map(abs, scores.values()))
    richer = sum(map(abs, scores_prefix.values()))
    assert abs(sum(row)) <= best <= richer <= hits
    assert richer**2 * charged <= den*sum(
        e for k, e in enumerate(energy) if k.bit_count() <= leading)
    return Fraction(hits+best, 2*hits), Fraction(hits+richer, 2*hits)


def threshold(g, n):
    # g >= n/(2-log2(3)) iff 4^g >= 2^n * 3^g.
    return 1 if (1 << (2*g)) >= (1 << n)*3**g else -1


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--depth", type=int, default=11)
    args = parser.parse_args()
    print(" n  test     t   leading    count+leading  whole low word+leading")
    for n in range(3, args.depth+1):
        labels = clocks(n)
        t = n//2
        b = min(2, n-t)
        for name, test in (("cut", lambda g: threshold(g, n)),
                           ("weight", lambda g: 1-2*(g.bit_count() & 1))):
            row = [0 if v is None else test(v[1]) for v in labels]
            p, q = empirical_projection(n, t, row, b)
            print(f"{n:2} {name:7} {t:2}      {b:2}         {float(p):.6f}"
                  f"          {float(q):.6f}")


if __name__ == "__main__":
    main()
