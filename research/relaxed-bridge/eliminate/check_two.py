"""Construct and independently replay every affine row in Two.md."""

from collections import Counter
import sys


def require(test):
    if not test:
        raise ValueError("invalid certificate")


POW3 = [3**j for j in range(61)]


def find_row(r, b):
    """On 2**b*k+r seek a forward word, then up to ten inverse odd steps."""
    width = 1 << b

    def back(y, a, l, gaps):
        # Current value on the progression is 2**(b-l)*3**a*k + y.
        if 50 * POW3[a] <= 49 << l:
            start = 0 if r > 1 else 1
            if 50 * (y + (POW3[a] << (b - l)) * start) <= 49 * (r + width * start):
                return gaps
        if not a or len(gaps) == 10 or y % 3 == 0:
            return None
        h = 3 - (y % 3)
        for gap in range(h, min(l, 3) + 1, 2):
            result = back(((y << gap) - 1) // 3, a - 1, l - gap, gaps + (gap,))
            if result is not None:
                return result
        return None

    def forward(y, a, left, edits):
        # No ten inverse odd steps can cut this slope below one.
        if (POW3[a] << 10) >= width * POW3[10]:
            return None
        if not left:
            gaps = back(y, a, b, ())
            return None if gaps is None else (edits, gaps)
        if y % 2 == 0:
            return forward(y // 2, a, left - 1, edits)
        result = forward((3 * y + 1) // 2, a + 1, left - 1, edits)
        if result is not None or len(edits) == 2:
            return result
        return forward((27 * y + 13) // 2, a + 3, left - 1, edits + (b - left + 1,))

    return forward(r, 0, b, ())


def replay(r, b, edits, gaps):
    """Replay via the raw U and D operations on both affine coefficients."""
    require(len(edits) <= 2 and len(gaps) <= 10)
    require(tuple(sorted(set(edits))) == edits and all(1 <= t <= b for t in edits))
    slope, constant = 1 << b, r
    for t in range(1, b + 1):
        require(slope % 2 == 0)
        odd = constant % 2
        require(odd or t not in edits)
        for _ in range(odd + 2 * (t in edits)):
            slope, constant = 3 * slope, 3 * constant + 1
        require(constant % 2 == 0)
        slope, constant = slope // 2, constant // 2
    for h in gaps:
        require(h in (1, 2, 3))
        slope, constant = slope << h, (constant << h) - 1
        require(slope % 3 == constant % 3 == 0)
        slope, constant = slope // 3, constant // 3
        require(slope % 2 == 0 and constant % 2 == 1)
    k = int(r == 1)
    require(0 < 50 * slope <= 49 * (1 << b))
    require(0 < 50 * (slope * k + constant) <= 49 * ((k << b) + r))
    return slope, constant


def main():
    remaining = [1]  # odd residues modulo 2
    counts = Counter()
    for b in range(2, 56):
        children = []
        for prior in remaining:
            for r in (prior, prior + (1 << (b - 1))):
                result = find_row(r, b)
                if result is None:
                    children.append(r)
                    continue
                edits, gaps = result
                replay(r, b, edits, gaps)
                counts[len(edits)] += 1
                if "--emit" in sys.argv:
                    print(b, r, edits, gaps)
        remaining = children
    require(not remaining)
    require(counts == {0: 901, 1: 1513, 2: 1899})
    print("PASS: 4313 leaves at depth <=55, edit counts", dict(sorted(counts.items())))


if __name__ == "__main__":
    main()
