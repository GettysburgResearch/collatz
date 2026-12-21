"""Small exact checks of the grid laws and finite truncations in COLOR.md."""

from collections import Counter
from math import comb


def run(v, d):
    y, q, numerator = v, 0, 0
    for i in range(d):
        bit = y & 1
        q += bit
        y = (3**bit * y + bit) // 2
        numerator = 3**bit * numerator + (bit << i)
    assert y << d == 3**q * v + numerator
    return y, q, numerator


def check_grid(d):
    n = 1 << d
    runs = [run(v, d) for v in range(n)]
    counts = Counter(q for _, q, _ in runs)
    assert all(counts[q] == comb(d, q) for q in range(d+1))
    observed = Counter(num % n for _, _, num in runs)
    grades = [q for _, q, _ in runs]
    inv = [pow(3, -q, n) for q in range(d+1)]
    for j in range(n):
        assert observed[j] == sum(
            grades[-j * inv[q] % n] == q for q in range(d+1)
        )
    for v, (_, q, num) in enumerate(runs):
        assert observed[num % n] == sum(
            grades[v * pow(3, g, n) % n] + g == q
            for g in range(q-d, q+1)
        )
        for x in (1, 2, 5):
            y, r, a = run(v+x, d)
            if r == q and y == runs[v][0]:
                assert a + 3**q * x == num
        z, r, a = run(3*v, d)
        if r+1 == q and z == runs[v][0]:
            assert a == num


def check_windows(limit):
    # All probabilities below are scaled by 2**limit. Truncate S_k <= limit.
    left, counts, visits = Counter(), Counter(), Counter()
    trit, adjusted = Counter(), Counter()
    for t in range(1, limit+1):
        for v in range(1, 1 << t, 2):
            y, k, num = run(v, t)
            mod = 3**k
            residue = num * pow(1 << t, -1, mod) % mod
            assert y == residue
            phase_num = ((residue << t) - num) // mod % (1 << t)
            assert phase_num == v
            visits[t, k, y, v] = 1
            for ell in range(1, t+1):
                if residue << ell <= mod:
                    trit[k, ell] += 1 << (limit-t)
                if phase_num <= (1 << (t-ell)):
                    left[k, ell] += 1 << (limit-t)
                if 1 << ell > mod:
                    assert (1 << t) - phase_num > (1 << (t-ell))
        for ell in range(1, t+1):
            for v in range(1, (1 << (t-ell))+1, 2):
                y, k, _ = run(v, t)
                if y << t <= (1 << (t-ell))*3**k:
                    adjusted[k, ell] += 1 << (limit-t)
                counts[k, ell] += 1 << (limit-t)
    assert left == counts
    assert trit == adjusted

    # At this cut all eligible endpoints are in the ordinary cycle.
    # Removing a lap shortens the time cut by 2 and lowers the grade by 1.
    for (k, ell), amount in left.items():
        if 8 * 3**k >= 1 << ell:
            continue
        m = 0
        while 8 * 3**k * 4**(m+1) <= (1 << ell) * 3**(m+1):
            m += 1
        recovered = 0
        for (t, j, y, v) in visits:
            if j != k-m or t+2*m > limit or y not in (1, 2):
                continue
            if v << ell <= 1 << (t+2*m):
                recovered += 1 << (limit-t-2*m)
        assert recovered == amount, (k, ell, m, recovered, amount)
    return len(left)


def check_correction():
    from fractions import Fraction
    for start in range(1, 280, 2):
        y, q = start, 0
        loss = Fraction(0)
        for t in range(45):
            reciprocal = Fraction(3**q * start, y << t)
            assert 1 - reciprocal == loss
            if y & 1:
                loss += reciprocal / (3*y + 1)
                q += 1
                y = (3*y + 1) // 2
            else:
                y //= 2


if __name__ == "__main__":
    check_correction()
    for d in range(1, 13):
        check_grid(d)
    windows = check_windows(15)
    print(f"Verified dyadic grids through d=12 and {windows} nonempty finite windows.")
