"""Finite identities for SLICES.md. Run with python3 -B check_slices.py.

We work on bounded portions of ordinary trajectories, without presupposing
either kind of infinite behaviour.
"""
from fractions import Fraction as F
from functools import lru_cache

from check_flux import next_mass
from check_increments import returns as uncached_returns
from check_transfer import require

returns = lru_cache(maxsize=None)(uncached_returns)


def increasing_sets():
    checks = strict = 0
    for z in range(1, 64, 2):
        span = 14
        targets = [returns(z, j)[0] for j in range(span + 1)]
        for k in range(-5, 6):
            old = frozenset()
            initial = max(0, -k)
            for n in range(initial, min(span, span - k) + 1):
                j = n + k
                target = targets[j]
                current = set()
                for x in range(1, 90, 2):
                    y, w = returns(x, n)
                    if y == target:
                        current.add(x)
                        terminal = returns(target, span - j)
                        require(returns(x, span - k) == (terminal[0], w * terminal[1]))
                        checks += 1
                require(old <= current, z, k, n)
                strict += old < current
                old = current
    return checks, strict


def lag_transition():
    # The sum over a complete inverse gap period, continued geometrically,
    # realizes integral h_r dm_{k-1} = integral h_{r+1} dm_k atomwise.
    levels = [[F(1)]]
    for _ in range(5):
        levels.append(next_mass(levels[-1]))
    tests = 0
    for r in range(5):
        a, b = levels[r:r + 2]
        period = 2 * len(a)
        for y in range(1, 97, 2):
            s = F(0)
            for g in range(1, period + 1):
                v = (y << g) - 1
                if v % 3:
                    continue
                x = v // 3
                stop, weight = returns(x, 1)
                require(stop == y)
                s += weight * a[x % len(a)] / x
            s /= 1 - F(1, 1 << period)
            require(s == b[y % len(b)] / y)
            tests += 1
    return tests


if __name__ == "__main__":
    checks, inclusions = increasing_sets()
    print(f"Entering path weights: {checks}, strict set inclusions: {inclusions}")
    print(f"Exact one-return weighted transfers: {lag_transition()}")
