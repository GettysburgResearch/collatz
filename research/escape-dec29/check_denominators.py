"""Finite returns in complete unit cosets for Denominators.md."""
from math import gcd


def step(n, b):
    return (3 * n + b) // 2 if n & 1 else n // 2


def unit_cosets(b):
    unassigned = {x for x in range(b) if gcd(x, b) == 1}
    while unassigned:
        seed = unassigned.pop()
        block = {seed}
        todo = [seed]
        while todo:
            x = todo.pop()
            for y in (2 * x % b, 3 * x % b):
                if y not in block:
                    assert y in unassigned
                    unassigned.remove(y)
                    block.add(y)
                    todo.append(y)
        yield block


def verify(b, bound=4, cap=500):
    assert gcd(b, 6) == 1
    cosets = units = cycles = longest = max_return = 0
    for block in unit_cosets(b):
        cosets += 1
        units += len(block)
        if cosets == 1:
            order = len(block)
        assert len(block) == order
        returns = {}
        for x in block:
            for m in range(bound):
                start = x + b * m
                y = start
                for t in range(1, cap + 1):
                    y = step(y, b)
                    if y < bound * b:
                        break
                else:
                    raise RuntimeError((b, start, "no return by cap"))
                assert y % b in block
                returns[start] = (y, t)
                max_return = max(max_return, t)
        done = set()
        found = 0
        for start in returns:
            if start in done:
                continue
            time = 0
            path = {}
            y = start
            while y not in path and y not in done:
                path[y] = time
                y, jump = returns[y]
                time += jump
            if y in path:
                found += 1
                period = time - path[y]
                longest = max(longest, period)
                # Independently verify the first return to this point and
                # the full (unreduced) cycle denominator.
                z = y
                q = 0
                for i in range(period):
                    q += z & 1
                    z = step(z, b)
                    assert (z == y) == (i + 1 == period)
                diff = 2**period - 3**q
                assert diff > 0 and diff % b == 0
            done.update(path)
        assert found > 0 and len(done) == bound * order
        cycles += found
    assert units == sum(gcd(x, b) == 1 for x in range(b))
    return order, cosets, cycles, longest, max_return


if __name__ == "__main__":
    for denominator in (5005, 63973, 85085):
        print(denominator, *verify(denominator))
