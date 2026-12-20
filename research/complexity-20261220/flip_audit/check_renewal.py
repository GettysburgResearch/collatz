"""Finite arithmetic checks for RENEWAL.md and GEOMETRY.md.

Checks exact affine, inverse-path and boundary identities only. In particular
it does not certify any Fourier estimate, lower density or limiting law.
"""
from collections import Counter
from fractions import Fraction as Q


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def word(x, length):
    q = D = mask = 0
    for j in range(length):
        if x & 1:
            mask |= 1 << j
            q += 1
            D = 3*D + (1 << j)
        x = step(x)
    return q, D, x, mask


def blocks():
    checks = 0
    for length in range(4, 11):
        period = 1 << length
        for a in range(3):
            power = 3**a
            for b in range(power):
                records = set()
                for u in range(period):
                    x = power*u+b
                    q, D, y, mask = word(x, length)
                    assert period*y == x*3**q+D
                    assert (D*pow(3, -q, period)+x) % period == 0
                    mod = 3**(a+q)
                    assert (3**q*b+D)*pow(period, -1, mod) % mod == y % mod
                    records.add(mask)
                    if q >= 2:
                        assert y % 9 == D*pow(period, -1, 9) % 9
                    for m in (-4, -1, 1, 3):
                        z = x+m*power*period
                        assert word(z, length) == (q, D, y+m*mod, mask)
                    m = length // 2
                    left = word(x, m)
                    right = word(left[2], length-m)
                    assert D == 3**right[0]*left[1]+(1 << m)*right[1]
                    assert right[2] == y and q == left[0]+right[0]
                    checks += 1
                assert len(records) == period
        for K in (1, 2):
            for q in range(K, length+1):
                for a in range(3):
                    scale = 3**(a+q-K)
                    for V in (period//2, period-1, period, period+1, 3*period+5):
                        m, rest = divmod(V, period)
                        assert V*scale//period == m*scale + rest*scale//period
    print("Block lifts and cuts", checks)


def admissible(x, t):
    grade = score = 0
    highest = -1
    for _ in range(t):
        highest = max(highest, score)
        odd = x & 1
        grade += odd
        score += 11-20*odd
        x = step(x)
    return grade, score > highest


def rows():
    checks = 0
    for y in range(1, 32):
        launches = {y: 0}
        all_seen = set()
        for t in range(11):
            current = Q(0)
            signed = Q(0)
            deletion = Q(0)
            following = {}
            for x, grade in launches.items():
                assert x > 0
                assert word(x, t)[2] == y
                assert admissible(x, t) == (grade, True)
                if y >= 3:
                    assert x not in all_seen
                    all_seen.add(x)
                high = 11*t-20*grade > 9
                odd = x % 3 == 2
                mass = Q(3**grade, 1 << t)
                current += mass
                signed += (3*odd-1)*mass
                deletion += 3*(odd and not high)*mass
                following[2*x] = grade
                if odd and high:
                    previous = (2*x-1)//3
                    assert previous > 0 and step(previous) == x
                    following[previous] = grade+1
                checks += 1
            next_mass = sum(Q(3**g, 1 << (t+1)) for g in following.values())
            assert next_mass-current == (signed-deletion)/2
            launches = following
    print("Retained inverse starts", checks)


def average():
    total = 0
    for t in range(1, 10):
        distribution = Counter()
        for w in range(1 << t):
            score = q = 0
            for i in reversed(range(t)):
                e = (w >> i) & 1
                q += e
                score += 11-20*e
                if score <= 0:
                    break
            else:
                distribution[q] += 1
        # For every admissible word, check the endpoint class and all
        # inverse branches directly on a small complete ternary period.
        counts = Counter()
        for y in range(1, 3**t + 1):
            states = [(y, 0)]
            for r in range(t):
                result = []
                for x, q in states:
                    result.append((2*x, q))
                    if x % 3 == 2 and 11*r-20*q > 9:
                        result.append(((2*x-1)//3, q+1))
                states = result
            for x, q in states:
                counts[q] += 1
        assert counts == Counter({q: n*3**(t-q) for q, n in distribution.items()})
        total += sum(counts.values())
    print("Inverse starts in complete ternary periods", total)


def birth():
    for P in range(24, 202, 2):
        j = 1 << (P-2)
        power = 1 << P
        assert pow(3, j, 2*power) == power+1
        prior = pow(3, j-1, power)
        assert prior == (1+2*power)//3
        assert all((prior >> (p-1)) & 3 in (1, 2) for p in range(2, P))
        assert (pow(3, j, power) >> (P//2-8)) & ((1 << 16)-1) == 0
    print("Open-tile birth examples", len(range(24, 202, 2)))


if __name__ == "__main__":
    blocks()
    rows()
    average()
    birth()
