"""Finite certificates for SWAP.md, using only integer arithmetic."""


def require(condition):
    if not condition:
        raise ArithmeticError("swap check failed")


def step(v):
    return (3 * v + 1) // 2 if v % 2 else v // 2


def path(x, k):
    values = [x]
    for _ in range(k):
        values.append(step(values[-1]))
    return values


def drop(v, changed):
    state = v
    for j in range(1, v.bit_length() + 1):
        state = changed.get(state, step(state))
        if state < v:
            return j, state
    return None


def word(q, period):
    # floor(j/log2(3)) by integer comparisons
    powers = [1]
    while powers[-1] <= 1 << period:
        powers.append(3 * powers[-1])
    u = [0] + [q - max(i for i, z in enumerate(powers)
                       if z <= 1 << (period - j))
               for j in range(1, period + 1)]
    require(u[1] == 1)
    return [u[j + 1] - u[j] for j in range(1, period)] + [1]


def check(x, q, period, modulus, tau_z, mode, exhaustive):
    w = word(q, period)
    B = 0
    for j, parity in enumerate(w):
        B = 3**parity * B + (parity << j)
    delta = 2**period - 3**q
    require((delta * x - B) % (modulus << period) == 0)
    values = path(x, period)
    b, z = values[-2:]
    a = (2 * x - 1) // 3
    require([v % 2 for v in values[:-1]] == w)
    require(a % 2 == b % 2 == 1 and step(a) == x)
    require(a not in values and (x - z) % modulus == 0)
    require(len(set(values[:-1])) == period)
    require(min(values[:-1]) == b and max(values[:-1]) < 3 * b)
    require(values[-3] == 2 * b and values[-4] % 2 == 1 and b % 3)
    limit = max(a, b)
    tail = path(z, tau_z)
    require(tail.index(1) == tau_z)
    require(tau_z > limit.bit_length())
    low = min(tail[:limit.bit_length() + 1])
    require(low > limit)
    changed = {b: x}
    if mode != "one":
        changed[a] = z
        require(sorted(changed.values()) == sorted(map(step, changed)))
    require((mode == "II") == (delta < 0))
    require((mode == "II") == (a < b))
    if exhaustive:
        mismatches = [v for v in range(1, limit + 1)
                      if drop(v, changed) != drop(v, {})]
        if mode == "I":
            require(a in mismatches and all(b < v <= a for v in mismatches))
        else:
            require(not mismatches)
        # For v > limit, hitting any changed input is already a strict drop.
        print(mode, "different drop records:", mismatches)
    print(mode, "period", period, "a,b,x,z", a, b, x, z,
          "minimum on guarded tail", low)


def three():
    a, b, c = 1915, 1819, 1787
    altered = {a: step(c), b: step(a), c: step(b)}
    require(altered == {a: 2681, b: 2873, c: 2729})
    require(sorted(altered.values()) == sorted(map(step, altered)))
    require(all((altered[v] - step(v)) % 48 == 0 for v in altered))
    cycle = [1819, 2873, 4310, 2155, 3233, 4850, 2425, 3638]
    for x, y in zip(cycle, cycle[1:] + cycle[:1]):
        require(altered.get(x, step(x)) == y)
        require(1 in path(x, 120))
    for v in (a, c):
        for _ in range(120):
            if v == 1:
                break
            v = altered.get(v, step(v))
        require(v == 1)
    require(path(1818, 14).index(1) == 14)
    require(not set(path(1818, 14)).intersection(altered))
    require(path(1819, 103).index(1) == 103)
    changes = []
    for v in range(1, a + 1):
        before, after = drop(v, {}), drop(v, altered)
        require((before is None) == (after is None))
        if before != after:
            changes.append((v, before, after))
    require(changes == [(1915, (8, 1819), (11, 1910))])
    print("three-image permutation, all descent bits identical, changes:", changes)


if __name__ == "__main__":
    for variant in ("one", "I"):
        check(2873, 5, 8, 48, 102, variant, True)
    check(1313273, 7, 11, 48, 103, "II", True)
    check(169708025, 12, 19, 48, 175, "II", False)
    three()
