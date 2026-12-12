"""Finite recurrence and density-boundary controls for FIRST.md."""
from collections import Counter
from fractions import Fraction
from check_current import require, step


def period(y):
    # Determine periodicity only for these tested addresses.
    x, p, q = y, 0, 0
    seen = set()
    while x not in seen:
        seen.add(x)
        q += x % 2
        x = step(x)
        p += 1
        if x == y:
            return p, q
    return None


def row_predecessors(row, exclude):
    new = []
    for x, q in row:
        if 2*x != exclude:
            new.append((2*x, q))
        if x % 3 == 2 and (2*x-1)//3 != exclude:
            new.append(((2*x-1)//3, q+1))
    return new


def visit_checks(y, n):
    cycle = period(y)
    row = first = [(y, 0)]
    history = []
    counts = 0
    for t in range(n):
        # Compare unrestricted inverse paths with paths stopped at first hit.
        all_counts = Counter(q for _, q in row)
        history.append(all_counts)
        freq = Counter(q for _, q in first)
        next_first = row_predecessors(first, y)
        following = Counter(q for _, q in next_first)
        signed = Counter()
        for x, q in first:
            signed[q] += 3*int(x % 3 == 2)-1
            z = x
            for _ in range(t):
                require(z != y)
                z = step(z)
            require(z == y)

        for a in range(t+2):
            old = closed = 0
            if cycle:
                length, grade = cycle
                if t >= length:
                    old = history[t-length][a-grade]
                closed = int(t+1 == length and a == grade)
            require(freq[a] == all_counts[a]-old)
            # Clear the common denominators 2^(t+1)y and the power of three.
            require(3*(following[a]+closed-freq[a]) ==
                    freq[a-1]+signed[a-1])
            counts += 1
        row, first = row_predecessors(row, None), next_first
    return counts


def density_boundaries(size, n):
    # Determine exactly which tested small y each x visits.
    hits = []
    for x in range(1, 3*n+1):
        seen = set()
        while x not in seen:
            seen.add(x)
            x = step(x)
        hits.append(seen)

    checks = 0
    for y in range(1, size+1):
        boundary = 0 if period(y) else Fraction(1, y)
        reciprocal = [0]
        inflow = [0]
        for x, seen in enumerate(hits, start=1):
            even = Fraction(1, 2*x)
            odd = Fraction(3, 2*x-1) if x % 3 == 2 else 0
            reciprocal.append(reciprocal[-1]+(2*even if y in seen else 0))
            inflow.append(inflow[-1]+(odd-even if y in seen else 0))
        for u in range(y, n+1):
            require(2*(inflow[3*u]+boundary) ==
                    2*reciprocal[2*u]-reciprocal[u]-reciprocal[3*u])
            checks += 1
    return checks


if __name__ == '__main__':
    print("First-visit grade checks:", sum(visit_checks(y, 17) for y in range(1, 65)))
    print("Density boundary checks:", density_boundaries(64, 128))
