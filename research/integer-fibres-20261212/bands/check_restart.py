"""Exact finite orbit, stopping, and lift checks for RESTART."""

from check_band import require


def step(x):
    return x // 2 if x % 2 == 0 else (3*x+1) // 2


def record(x, targets):
    visited = set()
    q = t = 0
    while x not in visited:
        if x in targets:
            return x, t, q
        require(t < 5000)
        visited.add(x)
        q += x % 2
        t += 1
        x = step(x)
    return None


def trace(x, count):
    out = set()
    for _ in range(count):
        out.add(x)
        x = step(x)
    require(x in out)
    return out


def stopping():
    total = miss = closed = 0
    saturation = trace(27, 300) | trace(255, 300)
    for targets in [{1}, {5}, {2, 27, 371, 1234}, {27, 255}]:
        for x in range(1, 4097):
            rec = record(x, targets)
            y = x
            before = False
            q = 0
            for i in range(13):
                if targets <= saturation and before:
                    require(y in saturation)
                    closed += 1
                if not before:
                    part = record(y, targets)
                    if part is None:
                        require(rec is None)
                        miss += 1
                    else:
                        z, t, g = part
                        require(rec == (z, t+i, g+q))
                    total += 1
                before |= y in targets
                q += y % 2
                y = step(y)
    require(miss > 0 and closed > 0)
    print(total, "exact restarts including", miss, "misses and", closed, "closure tests")


def lifts():
    checked = 0
    for k in range(13):
        for x in range(1, 2**k+1):
            for v in [1, 7, 269, 3**25+2]:
                y, z = x, x + 2**k*v
                q = 0
                for _ in range(k):
                    require(y % 2 == z % 2)
                    q += y % 2
                    y, z = step(y), step(z)
                require(z == y+3**q*v)
                checked += 1
    print(checked, "binary prefix lifts")


if __name__ == "__main__":
    stopping()
    lifts()
