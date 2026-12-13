"""Exact finite controls for the word sums of TAIL.md. No limiting claims."""
from collections import Counter

from check_current import require
from check_trit import trit


def root_rows(k):
    # Keep all root words with grade <= k, including variable final zeros.
    depth = 20*k//11
    scale = 1 << depth
    full = [[0]*(3**q) for q in range(k+1)]
    roots = [[0]*(3**q) for q in range(k+1)]
    slope_squares = [0]*(k+1)
    slopes = Counter()
    tilted = Counter()
    for t in range(depth+1):
        for w in range(1 << t):
            q = w.bit_count()
            if q > k:
                continue
            addr = trit(w, t) % (3**q)
            mass = (3**q) << (depth-t)
            full[q][addr] += mass
            if all(20*(w % (1 << i)).bit_count() >= 11*i for i in range(1, t+1)):
                roots[q][addr] += mass
                slope_squares[q] += mass**2
                slopes[t] += mass
                tilted[t] += (3**q) << (2*(depth-t))
    # Diagonal bound in the second moment and slope change of measure.
    for q in range(k+1):
        require(sum(f*f for f in roots[q]) >= slope_squares[q])
    for t in range(depth+1):
        require(slopes[t] * (1 << (depth-t)) == tilted[t])

    # Truncate the suffixes v and prefixes u at the full root horizon.
    # Their product includes all words under test.
    conditional = 0
    for j in range(k):
        for h in range(1, k+1-j):
            mean_numer = sum(roots[h])
            for addr, weight in enumerate(full[j]):
                lhs = sum(roots[j+h][addr::3**j])*scale
                require(lhs <= weight * mean_numer)
                conditional += 1

    # Check stopping at the first exceedance, as used in (8).
    stops = 0
    for threshold in [1, 2, 3, 5, 7, 11]:
        events = [set() for _ in range(k+1)]
        for z in range(3**k):
            running = 0
            for j in range(k+1):
                running += roots[j][z % (3**j)]
                if running > threshold*scale:
                    events[j].add(z % (3**j))
                    break
        for level, codes in enumerate(events):
            for h in range(1, k+1-level):
                mean_numer = sum(roots[h])
                future = sum(sum(roots[level+h][a::3**level]) for a in codes)
                present = sum(full[level][a] for a in codes)
                require(future*scale <= present*mean_numer)
                stops += 1
    return conditional, stops


def diagonal(n):
    # Sum P-th powers of the complete raw trit row numerators by Haar.
    row = [0] * (3**n)
    for w in range(1 << n):
        mult = 3**w.bit_count()
        for r in range(trit(w, n) % mult, len(row), mult):
            row[r] += mult
    tests = 0
    for p in [1, 2, 3, 4, 5]:
        need = (1 + 3**(p-1))**n * (3**n)
        actual = sum(x**p for x in row)
        require(actual == need if p == 1 else actual >= need)
        tests += 1
    return tests


if __name__ == "__main__":
    print("Conditional cylinders, stopped bounds:", root_rows(7))
    print("Raw diagonal checks:", sum(diagonal(n) for n in range(9)))
