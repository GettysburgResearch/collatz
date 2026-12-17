"""Finite checks for FLUX, using unbounded integers and rational arithmetic."""

from fractions import Fraction as Q


def shortcut(y):
    return (3 * y + 1) // 2 if y & 1 else y // 2


def verify_initial_segment(limit):
    worst = 0
    for x in range(2, limit + 1):
        y = x
        steps = 0
        while y >= x:
            y = shortcut(y)
            steps += 1
            assert steps <= 1000
        worst = max(worst, steps)
    return worst


def exp_bounds(x):
    # Taylor polynomial through 11 with a geometric bound on the tail.
    assert abs(x) < 1
    s = term = Q(1)
    for k in range(1, 12):
        term *= x / k
        s += term
    error = abs(term * x) / 11
    return s - error, s + error


def constants():
    a = exp_bounds(Q(-22, 64))[1]
    b = exp_bounds(Q(13, 64))[1]
    assert a < Q(3, 4) and a + b < 2
    # gamma > 1/400 is equivalent to exp(35/400) < 2^35/3^22
    assert exp_bounds(Q(35, 400))[1] < Q(2**35, 3**22)
    assert exp_bounds(Q(-21, 400))[1] < Q(243, 256)
    assert 1 / (2 * (1 - exp_bounds(Q(-1, 400))[1])) < 201
    assert max(Q(3 ** ((22 * t - 1) // 35), 2**t)
               for t in range(1, 21)) == Q(243, 256)
    assert Q(243, 256) + Q(201, 10**6) < Q(19, 20)
    assert Q(1, 8) - Q(20, 3 * 10**6) >= Q(1, 9)


def row(y, j, score=0):
    if j == 0:
        return Q(1)
    ans = row(2 * y, j - 1, score + 22) / 2
    if score > 13 and y % 3 == 2:
        ans += Q(3, 2) * row((2 * y - 1) // 3, j - 1, score - 13)
    return ans


def identity():
    # Check all origins by a forward scan, plus the exact predecessor identity.
    for j in range(9):
        y_max = 20
        masses = [0] * (1 + y_max)
        for x in range(1, y_max * 2**j + 1):
            z = x
            score = count = best = 0
            for _ in range(j):
                best = max(best, score)
                count += z % 2
                score += 22 - 35 * (z % 2)
                z = shortcut(z)
            if z <= y_max and (score > best or j == 0):
                masses[z] += 3**count
        for y in range(1, y_max + 1):
            assert Q(masses[y], 2**j) == row(y, j)
            assert row(y, j) == row(y + 3**j, j)
        mod = 3 ** (j + 1)
        values = [row(y, j) for y in range(1, mod + 1)]

        def g(y):
            return values[(y - 1) % mod]

        def transfer(y):
            val = g(2 * y) / 2
            if y % 3 == 2:
                val += Q(3, 2) * g((2 * y - 1) // 3)
            return val

        assert sum(transfer(y) - g(y) for y in range(1, mod + 1)) == 0
        for height in (20, 100, 1000):
            lhs = sum((transfer(y) - g(y)) / y
                      for y in range(1, height + 1))
            even = sum(g(x) / x for x in range(height + 1, 2 * height + 1)
                       if x % 2 == 0)
            bound = (2 * height - 1) // 3
            odd = sum(g(x) / x for x in range(bound + 1, height + 1)
                      if x % 2 == 1)
            correction = sum(g(x) / (x * (3 * x + 1))
                             for x in range(1, bound + 1, 2))
            assert lhs == even - odd - correction


if __name__ == "__main__":
    constants()
    identity()
    print("constants, strict rows and transfer identity checked")
    n = 10**6
    print("initial segment through", n,
          "verified, maximum first descent time", verify_initial_segment(n))
