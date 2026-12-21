"""Exact second moments and decision costs for hiding a digit band or random holes."""
import argparse
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import comb

from check_binary_law import labels, transform
from check_landing import addresses, components, landing, miss


def posterior_cost(table, words, radix, hidden):
    """Uniform posterior second moment and risk after optimal Boolean rounding."""
    groups = Counter()
    size = 1
    for i in hidden:
        size *= 2 if i == 0 else radix
    for x, y in zip(words, table):
        z = x
        for i in hidden:
            r = radix**i
            z -= (x//r % radix)*r
        groups[z] += y
    assert len(groups)*size == len(table)
    return (Fraction(sum(v*v for v in groups.values()), len(table)*size),
            Fraction(sum(min(v, size-v) for v in groups.values()), len(table)))


def experiment(radix, n):
    if radix == 2:
        table = labels(n, 5*n)[0]
        words = range(1 << n)
        mass = {i: Fraction(t*t, len(table)**2)
                for i, t in enumerate(transform(table)) if t}
        band = list(range((n+2)//3, (2*n+2)//3))
    else:
        words = addresses(n)
        table = [miss(landing(x, n), n) for x in words]
        mass = components(table, n)
        band = list(range((n+2)//3, n))
    score, risk = posterior_cost(table, words, radix, band)
    prev_score, prev_risk = None, None
    mask = sum(1 << i for i in band)
    m = len(band)
    for k in range(m+1):
        costs = [posterior_cost(table, words, radix, holes)
                 for holes in combinations(band, k)]
        avg_score = sum(z[0] for z in costs)/comb(m, k)
        avg_risk = sum(z[1] for z in costs)/comb(m, k)
        spectral = sum(v*comb(m-(j & mask).bit_count(), k)
                       for j, v in mass.items())/comb(m, k)
        assert avg_score == spectral >= score
        assert avg_risk <= risk
        if k:
            assert avg_score <= prev_score and avg_risk >= prev_risk
        prev_score, prev_risk = avg_score, avg_risk
        if k == min(2, m):
            few = avg_risk
    assert prev_score == score and prev_risk == risk
    print(f"{radix:5d} {n:4d} {m:4d}    {float(score):.6f}  "
          f" {float(risk):.6f}   {float(few):.6f}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bits", type=int, default=12)
    parser.add_argument("--trits", type=int, default=7)
    args = parser.parse_args()
    print("radix    n band   second moment    risk   <=2 holes risk")
    for r, d in [(2, args.bits), (3, args.trits)]:
        for n in range(4, d+1):
            experiment(r, n)


if __name__ == "__main__":
    main()
