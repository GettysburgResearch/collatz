"""Gap addresses, the real marks, first visits and exact annular identities."""

from fractions import Fraction as Q
from collections import Counter


def need(ok, why):
    if not ok:
        raise ArithmeticError(why)


def compositions(n):
    if n == 0:
        yield ()
        return
    for a in range(1, n + 1):
        for t in compositions(n - a):
            yield (a,) + t


def gap_side(y, limit):
    totals = Counter()
    for n in range(limit + 1):
        for gaps in compositions(n):
            k = len(gaps)
            num, t = 0, 0
            for g in reversed(gaps):
                num = (1 << t) + 3 * num
                t += g
            x, rem = divmod((y << n) - num, 3**k)
            if rem:
                continue
            need(x > 0 and x % 2, "positive odd lift")
            R = Q(num, 1 << n)
            s = 0
            x1 = y
            check = Q()
            for j, g in enumerate(gaps):
                s += g
                check += Q(3**j, 1 << s)
                x1, rem = divmod((x1 << g) - 1, 3)
                need(rem == 0, "inverse step")
            need(R == check and x1 == x, "two gap readings")
            totals[k, n, (y - R) / y] += Q(3**k, 1 << n)
    return totals


def first_side(y, limit):
    # Growing the tree one shortcut step at a time keeps the odd target stopped.
    v = Q(3, 4)
    totals = Counter()
    stack = [(y, 0, 0)]
    while stack:
        x, n, k = stack.pop()
        if x % 2:
            t = Q(3**k * x, (1 << n) * y)
            for i in range((limit - n) // 2 + 1 if y == 1 else 1):
                mark = t * v**i
                totals[k+i, n+2*i, mark] += y * mark / x
        if n == limit:
            continue
        if x * 2 != y:
            stack.append((x * 2, n+1, k))
        if x % 3 == 2 and (2*x-1) // 3 != y:
            stack.append(((2*x-1) // 3, n+1, k+1))
    return totals


def main():
    checked = 0
    for y in range(1, 20, 2):
        a = gap_side(y, 14)
        b = first_side(y, 14)
        need(a == b, ("lap expansion", y))
        checked += len(a)
    print("Gap and stopped inverse rows", checked)
    v = Q(3, 4)
    tests = 0
    powers = [v**i for i in range(27)]
    for u in powers[:9] + [Q(i, 12) for i in range(1, 13)]:
        for r in powers[10:24]:
            need(r < u, "scale")
            total = sum(x*u/(x*u) for x in powers if v*r < u*x <= r)
            need(total == 1, "half-open annulus")
            tests += 1
    print("Boundary comparisons", tests)


if __name__ == "__main__":
    main()
