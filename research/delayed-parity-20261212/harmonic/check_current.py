"""Finite exact controls for CURRENT.md and the row identities in TAO.md.

Run with python3 -B check_current.py. No analytic limit is tested.
"""
from collections import Counter
from fractions import Fraction
from math import comb, lcm


def require(ok):
    if not ok:
        raise AssertionError("finite control failed")


def step(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def check_cutoff(M, N):
    # Clear denominators in reciprocal masses and all one-step corrections.
    U = lcm(*range(1, 2 * M + 1))
    top = (3 * M + 1) // 2
    high = max(top, 2 ** (N + 1))
    states = list(range(high + 1))
    counts = [0] * (high + 1)
    b = [0] + [(3 * U // (2 * x - 1) if x % 3 == 2 else 0)
               - U // (2 * x) for x in range(1, M + 1)]
    total = sum(b)
    sign0 = sum((1 if x & 1 else -1) * (U // x)
                for x in range(1, M + 1))
    edge = [0]
    checks = 0
    for n in range(N + 1):
        # L_n(k) stopped at M, and b(x) pushed by the grade on [1,M].
        grade = [0] * (n + 1)
        charge = [0] * (n + 1)
        boundary = [0] * (n + 2)
        layers = [0] * (n + 1)
        for x in range(1, high + 1):
            q = counts[x]
            s = 2 * (states[x] & 1) - 1
            if x <= M:
                grade[q] += s * (U // x)
                charge[q] += b[x]
                if 2 * x > M:
                    boundary[q] -= s * (U // (2 * x))
            elif x <= top and x % 3 == 2:
                boundary[q + 1] += s * (3 * U // (2 * x - 1))
            if x <= 2 ** n:
                layers[q] += 1
                require(states[x + 2 ** n] == states[x] + 3 ** q)
                require(counts[x + 2 ** n] == q)
        # Exact telescoping at the finite cutoff. edge contains the
        # accumulated difference between cutoffs M and M/2, (3M+1)/2.
        for k in range(n + 1):
            require(layers[k] == comb(n, k))
            tail = sum(layers[k:])
            lhs = (2 ** n) * grade[k]
            rhs = (sign0 * layers[k]
                   + 2 * ((2 ** n) * sum(charge[k:]) - total * tail)
                   + edge[k])
            require(lhs == rhs)
            checks += 1
        edge = [(edge[k] if k <= n else 0)
                + (edge[k - 1] if k else 0)
                + (2 ** (n + 1)) * boundary[k] for k in range(n + 2)]
        for x in range(1, high + 1):
            counts[x] += states[x] & 1
            states[x] = step(states[x])
    return checks


def check_cones():
    checks = 0
    for y in range(1, 33):
        row = {(y, 0)}
        seen = set()
        for t in range(13):
            weights = [Fraction(3 ** j, 2 ** t) for x, j in row]
            old = sum(weights)
            charge = sum(w * (3 * int(x % 3 == 2) - 1)
                         for (x, j), w in zip(row, weights))
            dropped = sum(w for (x, j), w in zip(row, weights)
                          if x % 3 == 2 and 11 * t - 20 * j <= 9)
            new = set()
            for x, j in row:
                if y >= 3:
                    require(x not in seen)
                    seen.add(x)
                z, score, record = x, 0, -1
                for _ in range(t):
                    record = max(record, score)
                    score += 11 - 20 * (z & 1)
                    z = step(z)
                require(z == y and score == 11 * t - 20 * j and score > record)
                new.add((2 * x, j))
                if x % 3 == 2 and score > 9:
                    new.add(((2 * x - 1) // 3, j + 1))
            new_sum = sum(Fraction(3 ** j, 2 ** (t + 1)) for x, j in new)
            require(2 * (new_sum - old) == charge - 3 * dropped)
            row = new
            checks += 1
    return checks


def check_averages():
    # Each legal word is realized on a single ternary class. The average
    # over ternary residues equals the ballot probability for fair bits.
    for t in range(8):
        total = 0
        for y in range(1, 3 ** t + 1):
            row = [(y, 0)]
            for i in range(t):
                new = []
                for x, j in row:
                    new.append((x * 2, j))
                    if x % 3 == 2 and 11 * i - 20 * j > 9:
                        new.append(((2 * x - 1) // 3, j + 1))
                row = new
            total += sum(3 ** j for x, j in row)
        ballots = Counter({0: 1})
        for _ in range(t):
            nxt = Counter()
            for k, v in ballots.items():
                nxt[k + 11] += v
                if k > 9:
                    nxt[k - 9] += v
            ballots = nxt
        require(total == 3 ** t * sum(ballots.values()))
    return 8


if __name__ == '__main__':
    print("Signed grade identities:", sum(check_cutoff(m, 12)
                                           for m in [1, 2, 5, 37, 128, 501, 2048]))
    print("Inverse row updates:", check_cones())
    print("Ternary averages:", check_averages())
