"""Exact integer checks for the small arc in ANGULAR.md, Python >= 3.10."""
from itertools import combinations
from math import gcd, prod

DEN = 2000


def misses_arc(d):
    assert 1 <= d < 2*DEN
    # Distance from d/4 must be less than d/DEN, strictly less than 2.
    return not any(gcd(k, d) == 1 and DEN*abs(4*k-d) < 4*d
                   for k in range(d//4-2, d//4+3))


def factors(n):
    result = []
    p = 2
    while p*p <= n:
        power = 1
        while n % p == 0:
            n //= p
            power *= p
        if power > 1:
            result.append((p, power))
        p += 1
    if n > 1:
        result.append((n, n))
    return result


def clocks():
    possible = [d for d in range(1, 2*DEN) if misses_arc(d)]
    prime = {}
    pairs = set()
    triples = set()
    for d in possible:
        f = factors(d)
        assert prod(v for _, v in f) == d
        prime.update({v: p for p, v in f})
        labels = [v for _, v in f]  # ordered by underlying prime
        pairs.update(combinations(labels, 2))
        triples.update(combinations(labels, 3))
    groups = {}
    for v, p in prime.items():
        groups.setdefault(p, []).append(v)
    candidates = [(1, ())]
    for p in sorted(groups):
        extra = []
        for m, labels in candidates:
            for v in groups[p]:
                if all((u, v) in pairs for u in labels):
                    extra.append((m*v, labels+(v,)))
        candidates.extend(extra)
    folded = set()
    for m, labels in candidates:
        forced = set()
        for t in combinations(labels, 3):
            if t not in triples:
                forced.update(prime[u] for u in t)
        folded.add(m // prod(forced))
    print("Possible orders, clocks, folded clocks:",
          len(possible), len(candidates), len(folded))
    print("Largest clock, folded clock:", max(candidates)[0], max(folded))
    return folded


def height_bound(folded):
    h, power3 = 0, 1
    bound = 0
    for q in range(1, max(folded)+1):
        power2 = 1 << q
        if power3*3 < power2:
            power3 *= 3
            h += 1
        if q in folded:
            assert power3 < power2 < 3*power3
            bound = max(bound, h*power2 // (3*(power2-power3)))
    print("Upper bound for minimum:", bound)
    return bound


def verify_descent(bound):
    longest = 0
    for start in range(2, bound+1):
        y = start
        for t in range(1, 1001):
            y = (3*y+1)//2 if y % 2 else y//2
            if y < start:
                longest = max(longest, t)
                break
        else:
            raise AssertionError(start)
    print("Largest first drop time:", longest)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    verify_descent(height_bound(clocks()))
