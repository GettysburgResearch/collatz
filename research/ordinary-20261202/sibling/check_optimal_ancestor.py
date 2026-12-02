"""Replay the optimal inverse depth on positive ternary rings."""

from functools import cache


def require(condition, message):
    if not condition:
        raise ValueError(message)


def step(value):
    return (3 * value + 1) // 2 if value % 2 else value // 2


def first_one(value, limit):
    """Return a certified first hit, avoiding any assumption on unknown starts."""
    odds = 0
    for raw in range(limit + 1):
        if value == 1:
            return raw, odds
        odds += value % 2
        value = step(value)
    return None


@cache
def optimum(h):
    # P=1 spends exactly 2h clocks. A cheaper virtual leaf must satisfy p<=4^h/3^h.
    best, pivot = 2 * h, 1
    for p in range(3, 4**h // 3**h + 1, 2):
        first = first_one(p, 2 * h)
        if first is None:
            continue
        t, q = first
        if q <= h:
            length = t + 2 * (h - q)
            charged = length + int(p % 3 == 2)
            if charged < best:
                best, pivot = charged, p
    return best, pivot


def threshold(h, charged):
    j = 1
    while 2 ** (charged + j) >= 3 ** (h + j):
        j += 1
    return j


def reverse_optimum(h):
    # This independent traversal starts at the target and branches on legal inverses.
    best = 2 * h
    queue = [(1, 0, 0)]
    while queue:
        p, length, odds = queue.pop()
        if odds == h:
            best = min(best, length + int(p % 3 == 2))
            continue
        if length + h - odds > best:
            continue
        queue.append((2 * p, length + 1, odds))
        if p % 3 == 2:
            queue.append(((2 * p - 1) // 3, length + 1, odds + 1))
    return best


def witness(h, j, p, lifts):
    first = first_one(p, 2 * h)
    require(first is not None, "missing virtual path")
    t, q = first
    length = t + 2 * (h - q)
    extra = int(p % 3 == 2)
    modulus = 3**j
    unit = -(2**extra * p + 1) * pow(2, -length - extra, modulus) % modulus
    require(unit % 3 != 0, "lost exact ring")
    witnesses = []
    for i in lifts:
        u = unit + i * modulus
        if u % 2:
            u += modulus
        x = 1 + 3**h * u
        w = (p + 2**length * u) * 2**extra
        n = (w + 1) * 2**j // modulus - 1
        require(n > 0 and n % 2 == 1 and n < x, "positive smaller ordinary start")
        y, counted = n, 0
        for _ in range(j + extra + length):
            counted += y % 2
            y = step(y)
        require((y, counted) == (x, h + j), "wrong physical ancestor")
        witnesses.append((x, n))
    return unit, witnesses


def mersenne_exponent(h, j, unit):
    target = 2 + 3**h * unit
    k = 1
    for exponent in range(1, h + j):
        modulus = 3 ** (exponent + 1)
        period = 2 * 3 ** (exponent - 1)
        lifts = [k + t * period for t in range(3)]
        k, = (i for i in lifts if pow(2, i, modulus) == target % modulus)
    return k


def check():
    for h in range(1, 19):
        require(reverse_optimum(h) == optimum(h)[0], "forward and reverse optimum disagree")
    literal = examples = 0
    for h in range(1, 36):
        best, p = optimum(h)
        j = threshold(h, best)
        unit, values = witness(h, j, p, (0, 3, 40, 10**8))
        examples += len(values)
        k = mersenne_exponent(h, j, unit)
        if h >= 2:
            require(k % 6 == 1, "selected row congruence")
        if k < 40000:
            x = 2**k - 1
            u = (x - 1) // 3**h
            require(u % (3**j) == unit and u % 3, "actual Mersenne residue")
            eps = int(p % 3 == 2)
            w = 2**eps * (p + 2 ** (best - eps) * u)
            z = (w + 1) * 2**j // 3**j - 1
            value, count = z, 0
            for _ in range(best + j):
                count += value % 2
                value = step(value)
            require(0 < z < x and value == x and count == h + j, "literal Mersenne path")
            literal += 1
    audited = 0
    for n in range(1, 10000, 2):
        x, odds = n, 0
        for _ in range(90):
            odds += x % 2
            x = step(x)
            if x <= n or x % 6 != 1:
                continue
            power, h = x - 1, 0
            while power % 3 == 0:
                h += 1
                power //= 3
            require(odds >= h + threshold(h, optimum(h)[0]), "too-cheap physical descent")
            audited += 1
    require(first_one(837799, 329) == (329, 195), "uniform saved-clock seed")
    print(f"{audited} observed positive descents obey the threshold; {examples} constructed "
          f"ancestors and {literal} literal Mersenne paths attain it.")


if __name__ == "__main__":
    check()
