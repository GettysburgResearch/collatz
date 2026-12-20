"""Finite clock labels, counted joins and Walsh collision identities."""
import argparse
from fractions import Fraction

from check_binary_law import transform


def clocks(n):
    """First hit of 1 through 5n steps. Verify the aligned decomposition."""
    out = []
    for x in range(1 << n, 2 << n):
        path = []
        y = x
        grade = 0
        for t in range(5*n+1):
            path.append((y, grade))
            if y == 1:
                break
            grade += y & 1
            y = (3*y+1)//2 if y & 1 else y//2
        if path[-1][0] != 1:
            out.append(None)
            continue
        l = len(path)-1
        g = path[-1][1]
        # Independent recursion from every state. Check both additive clocks.
        remaining = 0
        for t in range(l, -1, -1):
            y, q = path[t]
            if t != l:
                remaining += y & 1
            assert q+remaining == g
            for a, b in ((1, 0), (0, 1), (1, 1)):
                assert ((a*t+b*q) + (a*(l-t)+b*remaining)) % 2 == (a*l+b*g) % 2
        # The cut date uses the baseline x and the measured grade.
        level = max(1, n//2)
        for t, (y, q) in enumerate(path):
            z = 3**q*x
            assert z <= y << t
            if z < (1 << (level+t)):
                assert t == z.bit_length()-level and path[t-1][0] % 2 == 0
                break
        else:
            raise AssertionError("A path reaching 1 must have crossed")
        out.append((l, g))
    return out


def verify(n, labels, kind):
    m = len(labels)
    hits = sum(v is not None for v in labels)
    if kind == "pair":
        energy = [0]*m
        for label in set(labels)-{None}:
            row = transform([int(t == label) for t in labels])
            energy = [v+a*a for v, a in zip(energy, row)]

        def inner(i, j):
            return int(labels[i] is not None and labels[i] == labels[j])
    else:
        def phase(v):
            if v is None:
                return 0
            l, g = v
            exponent = {"l": l, "g": g, "l+g": l+g}[kind]
            return 1-2*(exponent & 1)

        row = list(map(phase, labels))
        energy = [a*a for a in transform(row)]

        def inner(i, j):
            return row[i]*row[j]
    assert sum(energy) == m*hits
    signs = transform(energy)
    if n <= 12:
        for mask in range(m):
            if mask.bit_count() <= 2:
                assert signs[mask] == m*sum(inner(i, i ^ mask) for i in range(m))
    for k in (1, 2):
        if k == 1:
            lhs = sum(signs[1 << j] for j in range(n))
        else:
            lhs = sum(signs[(1 << i) ^ (1 << j)]
                      for i in range(n) for j in range(n))
        assert lhs == sum(a*(n-2*i.bit_count())**k for i, a in enumerate(energy))
    return Fraction(sum(a*i.bit_count() for i, a in enumerate(energy)), n*m*hits)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--depth", type=int, default=11)
    args = parser.parse_args()
    print(" n    hits/total      spectral E[D/n] for pair, l, g, l+g parities")
    for n in range(2, args.depth+1):
        labels = clocks(n)
        hits = sum(v is not None for v in labels)
        assert hits > 0
        means = [verify(n, labels, k) for k in ("pair", "l", "g", "l+g")]
        print(f"{n:2d} {hits:6d}/{len(labels):6d}    " +
              "  ".join(f"{float(x):.6f}" for x in means))


if __name__ == "__main__":
    main()
