"""Compare the infinite predicate to finite orbit and first-contact computations."""

from collections import Counter
from math import comb, log, pi, sqrt


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def first_contact(start):
    x, u = start, 0
    for t in range(1, 2001):
        u += 2*(x % 2)-1
        x = step(x)
        if u <= 0:
            return t, x
        if x == 1:
            # Every later prefix of the cycle 10 has nonnegative imbalance.
            return 0, x
    raise ArithmeticError("neither contact nor a witnessed arrival")


def minima(cap):
    """Dynamic program using known future minimum at 1."""
    memo = {1: 0}
    for start in range(1, cap+1):
        chain = []
        x = start
        while x not in memo and len(chain) <= 2000:
            chain.append(x)
            x = step(x)
        assert x in memo
        for a in reversed(chain):
            memo[a] = min(0, 2*(a % 2)-1 + memo[step(a)])
    return memo


def primitive_inverses(y, m):
    todo = [(2*y, 1, 1)]
    while todo:
        x, t, dist = todo.pop()
        remaining = 2*m-t
        if remaining == 1:
            if dist == 1 and x % 3 == 2:
                yield (2*x-1)//3
            continue
        if dist + 1 <= remaining - 1:
            todo.append((2*x, t+1, dist+1))
        if dist > 1 and x % 3 == 2:
            todo.append(((2*x-1)//3, t+1, dist-1))


def finite_checks(cap):
    h = minima(cap)
    counts = Counter()
    for x in range(1, cap+1):
        t, y = first_contact(x)
        assert (t == 0) == bool(x % 2 and h[step(x)] >= 0)
        assert t <= 1 or t % 2 == 0
        counts[t, y] += 1
        if t >= 4:
            m = t//2
            assert 8*(y-1)*4**m + 4**m + 8*3**m <= 8*3**m*x
    assert counts[0, 1] > 0
    for m in range(1, 9):
        total = 0
        a, b = 3**m, 4**m
        for y in range(1, max(a, a*cap//b+1)+1):
            xs = list(primitive_inverses(y, m))
            if y <= a:
                total += len(xs)
            assert counts[2*m, y] == sum(x <= cap for x in xs)
        assert total*m == comb(2*m-2, m-1)
    print(f"exact agreement at {cap} ordinary starts and 8 complete periods")


def range_samples(power):
    chosen = 0
    for x in range(1, 2**power+1):
        chosen += int(first_contact(x)[0] == 0)
        if x >= 1024 and (x & (x-1)) == 0:
            print(x, chosen, f"{chosen*sqrt(log(x))/x:.8f}")
    print("asymptotic coefficient", sqrt((log(2)-log(3)/2)/(2*pi)))


if __name__ == "__main__":
    finite_checks(32768)
    range_samples(18)
