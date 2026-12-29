"""Finite integer checks of the odd endpoint law in Moment.md."""

from fractions import Fraction
from itertools import product


def require(condition, label):
    if not condition:
        raise ValueError(label)


def law(rows, denom):
    # Fold the geometric gap probability on the exact unit group period.
    mod = 3 * len(rows)
    period = 2 * len(rows)
    counts = [0] * mod
    for g in range(1, period + 1):
        weight = 3 << (2 * (period - g))
        inv = pow(2, -g, mod)
        for suffix, n in enumerate(rows):
            counts[(1 + 3 * suffix) * inv % mod] += weight * n
    denom *= (1 << (2 * period)) - 1
    require(sum(counts) == denom, "total law")
    return counts, denom


def direct(rows, denom, d):
    mod = 3**d
    period = 2 * (mod // 3)
    counts = [0] * mod
    for gaps in product(range(1, period + 1), repeat=d):
        cumulative = 0
        residue = 0
        for j, g in enumerate(gaps):
            cumulative += g
            residue += 3**j * pow(2, -cumulative, mod)
        y = residue % mod
        if y % 2 == 0:
            y += mod
        x = y
        for g in gaps:
            x, rem = divmod((x << g) - 1, 3)
            require(rem == 0 and x % 2 == 1 and x > 0, "inverse legality")
        cost = 0
        z = x
        for _ in range(d):
            z = 3 * z + 1
            h = (z & -z).bit_length() - 1
            z >>= h
            cost += h
        require((z, cost) == (y, cumulative), "forward bijection")
        counts[y % mod] += 3**d << (2 * (d * period - cumulative))
    scale = ((1 << (2 * period)) - 1) ** d
    require(all(x * scale == y * denom for x, y in zip(rows, counts)),
            "direct gap law")


def check(depth=6, bound=4096):
    rows = [1]
    denom = 1
    prev = None
    trajectories = [(x, 0) for x in range(1, bound, 2)]
    for d in range(depth + 1):
        mod = 3**d
        require(max(rows) * 2 * 4**d <= 3 * 3**d * denom, "cylinder bound")
        if 0 < d <= 3:
            direct(rows, denom, d)
        moment = sum(Fraction(mod * rows[y % mod], denom * y**2)
                     for y in range(1, 2 * mod, 2))
        # Enclose Z_d by each positive series independently. The integer
        # tail after x < bound costs at most 1/(bound-1). For the trit
        # law the omitted k>=16 cost at most 1/(4*15*3^d).
        from_endpoints = sum(Fraction(mod * rows[y % mod], denom * y**2)
                             for y in range(1, 32 * mod, 2))
        from_starts = sum(Fraction(mod * mod, (y << t)**2)
                          for y, t in trajectories)
        low = max(from_endpoints, from_starts)
        high = min(from_endpoints + Fraction(1, 60 * mod),
                   from_starts + Fraction(1, bound - 1))
        require(moment <= low <= high, "matching positive series")
        if prev is not None:
            require(high < prev, "strict decrease of Z")
        prev = low
        print(f"d={d}, M in millionths {int(10**6 * moment)} to "
              f"{int(10**6 * moment)+1}, Z in millionths "
              f"{int(10**6 * low)} to {int(10**6 * high)+1}")
        if d == depth:
            break
        rows, denom = law(rows, denom)
        next_trajectory = []
        for y, t in trajectories:
            raw = 3 * y + 1
            h = (raw & -raw).bit_length() - 1
            next_trajectory.append((raw >> h, t + h))
        trajectories = next_trajectory


if __name__ == "__main__":
    check()
