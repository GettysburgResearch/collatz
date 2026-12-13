"""Finite checks for pairing at a hard cutoff and equation (3) of CORRECTION.

No orbit classification or limiting estimate is tested.
"""
from fractions import Fraction as Q
from math import lcm


def require(ok):
    if not ok:
        raise AssertionError("finite identity failed")


def crossings(end=14):
    """Test all nonnegative bridges ending at their maximum.

    A crossing from h at date j has cutoff coordinate
    exp(a h - nu j) = 3^((h+j)/2) / 2^j. Compare all thresholds.
    """
    walks = pairs = cuts = 0
    for word in range(1 << end):
        r = [0]
        for j in range(end):
            r.append(r[-1] + (2 * (word >> j & 1) - 1))
        if min(r) != 0 or max(r) != r[-1]:
            continue
        walks += 1
        seen = set()
        terms = []
        for j, h in enumerate(r[:-1]):
            up = r[j + 1] > h
            first = up and h not in seen
            if up:
                seen.add(h)
            else:
                k = next(t for t in range(j + 1, end)
                         if r[t] == h - 1 and r[t + 1] == h)
                require(3 ** ((k + h - 1) // 2) * 2 ** j <
                        3 ** ((j + h) // 2) * 2 ** k)
                pairs += 1
            # Any nonnegative decreasing weight on the levels is allowed.
            weight = (end + 1 - h) ** 2
            threshold = 3 ** ((h + j) // 2) * 2 ** (end - j)
            terms.append((threshold, weight * (int(up) * 2 - 1 - int(first))))
        require(len(seen) == r[-1])
        total = 0
        for threshold, value in sorted(terms):
            total += value
            require(total >= 0)
            cuts += 1
    return walks, pairs, cuts


def change_variables(limit=120):
    """Use artificial positive labels satisfying the two predecessor laws.

    The laws are needed on the finite set x<=3Y only. Stop the orbit
    at 4 or above that set, so omit x=4 and its incoming labels by
    taking the invariant component to be the points escaping the set
    without visiting the standard pair or 4.
    """
    tests = 0
    for y in range(1, limit + 1):
        unit = lcm(*range(1, 6 * y + 1))

        def get(x):
            v = Q(1)
            seen = set()
            while x <= 3 * y:
                require(x not in seen)
                seen.add(x)
                if x <= 2 or x == 4:
                    return None
                if x % 2:
                    v *= Q(3 * x, 3 * x + 1)
                    x = (3 * x + 1) // 2
                else:
                    x //= 2
            return v

        # For every x<=3Y, all needed odd predecessors are <=2Y.
        # Even predecessors in the right side of (3) are <=2Y as well.
        jumps = {}
        for x in range(1, 3 * y + 1):
            v = get(x)
            if v is None:
                continue
            jumps[v] = jumps.get(v, 0) - (unit // x)
            if x % 3 == 2:
                w = v * Q(2 * x - 1, 2 * x)
                jumps[w] = jumps.get(w, 0) + 6 * (unit // (2 * x - 1))
            jumps[v] -= ((2 * int(x <= 2 * y) - int(x <= y) - 1)
                         * (unit // x))
        require(all(t == 0 for t in jumps.values()))
        tests += len(jumps)
    return tests


if __name__ == "__main__":
    print("Walks, pairs, threshold tests", crossings())
    print("Correction identities", change_variables())
