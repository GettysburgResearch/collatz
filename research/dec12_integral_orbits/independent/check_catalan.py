"""Independent integer checks of finite claims in CATALAN.md."""
from collections import Counter
from math import comb


def verify(condition):
    if not condition:
        raise ArithmeticError("failed exact Catalan check")


def walk(x, dates):
    height = 0
    lowest = 0
    for _ in range(dates):
        if x % 2:
            height += 1
            x = (3 * x + 1) // 2
        else:
            height -= 1
            x //= 2
        lowest = min(lowest, height)
    return x, height, lowest


def step(landings):
    parents = {}
    for x, k in landings.items():
        parents[2 * x] = k + 1
        if x % 3 == 2 and k:
            parents[(2 * x - 1) // 3] = k - 1
    return parents


def totals(landings, n):
    masses = Counter()
    trits = Counter()
    for x, k in landings.items():
        power = 3 ** ((n - k) // 2)
        masses[k] += power
        if x % 3 == 2:
            trits[k] += power
    return masses, trits


def ballot_count(n, k):
    if k < 0 or n < k or (n - k) % 2:
        return 0
    a = (n - k) // 2
    return comb(n, a) - (comb(n, a - 1) if a else 0)


def check_columns(max_depth):
    all_totals = [Counter() for _ in range(max_depth + 1)]
    q = 3 ** (max_depth // 2)
    count = 0
    for y in range(1, q + 1):
        old, oldtrits = Counter(), Counter()
        front = {y: 0}
        for n in range(max_depth + 1):
            mass, trits = totals(front, n)
            all_totals[n].update(mass)
            for x, k in front.items():
                count += 1
                verify(walk(x, n) == (y, -k, -k))
                scale = 3 ** ((n - k) // 2)
                verify((y - 1) * 2**n + 2**k * scale <= x * scale <= y * 2**n)
            if n:
                for k in range(n + 1):
                    verify(mass[k] == old[k - 1] + 3 * oldtrits[k + 1])
            old, oldtrits = mass, trits
            if n < max_depth:
                front = step(front)
    for n in range(max_depth + 1):
        for k in range(n + 1):
            verify(all_totals[n][k] == q * ballot_count(n, k))
    return q, count


def check_forward(cap, depth):
    # At fixed x the forward walk is independent of the inverse enumeration.
    forwards = Counter()
    backwards = Counter()
    for x in range(1, cap * 2**depth + 1):
        y, h, low = walk(x, depth)
        if h == low and y <= cap:
            forwards[(x, y, -h)] += 1
    for y in range(1, cap + 1):
        front = {y: 0}
        for _ in range(depth):
            front = step(front)
        for x, k in front.items():
            backwards[(x, y, k)] += 1
    verify(forwards == backwards)
    return sum(forwards.values())


if __name__ == "__main__":
    targets, checked = check_columns(14)
    exact = check_forward(24, 12)
    print(f"{targets} targets through depth 14, {checked} inverse cells checked")
    print(f"At depth 12, {exact} physical source/endpoint pairs for y <= 24")
