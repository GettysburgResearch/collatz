"""Exact finite identities for FLUX.md. No assertion on convergence."""

from fractions import Fraction as Q
from itertools import product


def require(condition, context):
    if not condition:
        raise ArithmeticError(context)


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def weight(x):
    return Q(3 * x, 3 * x + 1) if x % 2 else 1


def parents(y):
    return [2 * y] + ([(2 * y - 1) // 3] if y % 3 == 2 else [])


def rows_and_thresholds():
    size = 64
    interior = range(1, size + 1)
    extended = range(1, 2 * size + 1)
    entering = [x for x in extended if x > size and step(x) <= size]
    leaving = [x for x in interior if step(x) > size]
    prior = [x for x in extended if step(x) <= size]
    rows = checks = 0
    for n in range(9):
        # Accumulate the entire backward cone from its possible sources.
        h = [Q(0) for _ in range(2 * size + 1)]
        expansion = [Q(1, x) if x else Q(0) for x in range(2 * size + 1)]
        for x in range(1, (2 * size << n) + 1):
            y, v = x, Q(1)
            defect = Q(3 * (x % 3 == 2) - 1, 2 * x)
            for _ in range(n):
                if y <= 2 * size:
                    expansion[y] += defect * v
                v *= weight(y)
                y = step(y)
            if y <= 2 * size:
                h[y] += v / x
        require(expansion == h, ("transport", n))
        rows += len(h) - 1
        # Solve the exact stationary equations inside the finite interval,
        # using h_n as incoming data just outside it.
        solved = {x for x in extended if x > size}
        pending = set(interior) - {1, 2}
        while pending:
            ready = {y for y in pending if set(parents(y)) <= solved}
            require(ready, ("unexpected cycle in cut", pending))
            for y in ready:
                h[y] = sum(weight(x) * h[x] for x in parents(y))
            solved.update(ready)
            pending -= ready
        h[1] = h[2] = 4 * h[4]
        for y in interior:
            require(h[y] == sum(weight(x) * h[x] for x in parents(y)), y)

        for t in sorted(set(h) | {Q(1, 100)}):
            for f in (lambda u: max(0, u - t), lambda u: int(u > t)):
                left = sum(f(h[y]) - sum(f(weight(x) * h[x]) for x in parents(y))
                           for y in interior)
                loss = sum(f(h[x]) - f(weight(x) * h[x]) for x in prior)
                edge = sum(f(h[x]) for x in leaving) - sum(f(h[x]) for x in entering)
                require(left - loss == edge, ("threshold", n, t))
                checks += 1
    return rows, checks


def variation():
    # Synthetic weighted laps with prescribed external inflow.
    # These are algebraic controls, not putative Collatz cycles.
    cases = 0
    for length in range(2, 7):
        for inflow in product(range(3), repeat=length):
            v, d = Q(1), Q(0)
            for i, amount in enumerate(inflow, 1):
                v, d = v * weight(i), d * weight(i) + amount
            h = [d / (1 - v)]
            for i, amount in enumerate(inflow, 1):
                h.append(h[-1] * weight(i) + amount)
            require(h[0] == h[-1], inflow)
            total = sum(abs(u - w) for u, w in zip(h, h[1:]))
            require(total <= 2 * sum(inflow), ("variation", inflow))
            levels = sorted(set(h))
            integral = sum((b - a) * sum((u > a) != (w > a)
                           for u, w in zip(h, h[1:]))
                           for a, b in zip(levels, levels[1:]))
            require(integral == total, ("crossings", inflow))
            cases += 1
    return cases


if __name__ == "__main__":
    print("transported entries, threshold balances", rows_and_thresholds())
    print("synthetic cycle variations", variation())
