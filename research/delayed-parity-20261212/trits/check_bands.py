"""Exact two-walk and signed hypergeometric bridge identity."""

from collections import defaultdict
from itertools import product
from math import comb


def row(n, q):
    return comb(n, q) if 0 <= q <= n else 0


def signed(n, k, q, r):
    left = [row(k, a) * row(n-k, q-a) for a in range(k+1)]
    right = [row(k, b) * row(n-k, r-b) for b in range(k+1)]
    return sum(x*y*((b > a) - (a > b))
               for a, x in enumerate(left) for b, y in enumerate(right))


def compare():
    pairs = totals = 0
    for k in range(17):
        table = {(a, b): row(k, a)*row(k, b)
                 for a, b in product(range(k+1), repeat=2)}
        for n in range(k, 17):
            observed = predicted = 0
            for q in range(n+1):
                if sum(table.get((q, r), 0) for r in range(n+1)) != row(n, q)*2**n:
                    raise AssertionError("binomial marginal")
                for r in range(q+1, n+1):
                    match = signed(n, k, q, r)
                    if table.get((q, r), 0) != match:
                        raise AssertionError("bridge formula")
                    pairs += 1
                    predicted += match * ((q % 3) - (r % 3))**2
            for (q, r), v in table.items():
                observed += v * ((q % 3) - (r % 3))**2
            if observed != 2*predicted:
                raise AssertionError("difference form")
            totals += 1
            moved = defaultdict(int)
            for (q, r), v in table.items():
                for e, f in product((0, 1), repeat=2):
                    moved[q+e, r+(e if q == r else f)] += v
            table = moved
    return pairs, totals


if __name__ == "__main__":
    print("bands off-diagonal pairs and difference forms", compare())
