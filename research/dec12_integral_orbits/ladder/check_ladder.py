"""Finite cross-checks. These do not test a conjectural height cutoff."""
from collections import Counter, defaultdict
from fractions import Fraction


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def require(p):
    if not p:
        raise AssertionError


def forward(x):
    """Read forward to the first nonpositive score or a proven cutoff."""
    s, bound, t, y = 0, 3, 0, x
    while True:
        t += 1
        s += 2 if y % 2 else -3
        y = step(y)
        if y < 320 or s < 0:
            break
        if s < bound:
            bound = s
            if y % 4 == 3:
                yield t, y
        if s == 0:
            break
        # The returned edges cannot have length > 64 log2 x by GRAPH (3).
        if t >= 64 * x.bit_length():
            break


def backward(y, max_t):
    """Read in reverse to the first weak nonnegative score, independently."""
    pending = [(0, y, 0)]
    while pending:
        t, z, s = pending.pop()
        if t == max_t:
            continue
        pending.append((t + 1, 2 * z, s - 3))
        if z % 3 == 2:
            x = (2 * z - 1) // 3
            if x < 320:
                continue
            if s + 2 < 0:
                pending.append((t + 1, x, s + 2))
            elif x % 4 == 3:
                yield t + 1, x


def check_edges():
    histogram, small, up, longest = Counter(), Counter(), set(), {}
    for u in range(81, 65537):
        x = 4 * u - 1
        edges = list(forward(x))
        histogram[len(edges)] += 1
        require(len(edges) <= 3)
        if edges:
            longest[x] = edges[-1]
        growth = [(t, (y + 1) // 4) for t, y in edges if y >= x]
        want = ([(1, 3*u // 2)] if u % 2 == 0 else
                [(3, (9*u + 1) // 8)] if u % 8 == 7 else [])
        require(growth == want)
        for t, v in growth:
            require(v not in up)
            up.add(v)
        for t, y in edges:
            if t > 3:
                k = max(0, t - 8)
                require(100 * y * 32**k <= 97 * x * 31**k)
            if y <= 4095 and t <= 24:
                small[x, t, y] += 1
    reverse = Counter((x, t, y) for y in range(323, 4096, 4)
                      for t, x in backward(y, 24) if x <= 262143)
    require(small == reverse)
    print("Edge histogram", sorted(histogram.items()), "uphill", len(up),
          "mutually checked edges", sum(small.values()))
    print("Maximum duration among longest choices", max(t for t, y in longest.values()))


def check_passage():
    # Compare raw forward simulation against inverse expansion D^k G
    # on a finite graph using both weights at exponent one.
    hi = 8191
    incoming = defaultdict(list)
    for y in range(323, hi + 1, 4):
        for t, x in backward(y, 20):
            if x <= hi:
                incoming[y].append((t, x))
    back, direct = Counter(), Counter()
    for target in range(323, hi + 1, 4):
        front = [(target, 0)]
        while front:
            y, n = front.pop()
            for t, x in incoming[y]:
                if n + t > 20:
                    continue
                if t <= 3:
                    back[x, n+t, target] += 1
                else:
                    front.append((x, n+t))
    for x in range(323, hi + 1, 4):
        for t, y in forward(x):
            if t > 3 or y > hi:
                continue
            front = [(y, t)]
            while front:
                z, n = front.pop()
                direct[x, n, z] += 1
                for l, w in forward(z):
                    if l > 3 and l + n <= 20:
                        front.append((w, l+n))
    require(back == direct)
    slope, physical = Fraction(), Fraction()
    for (x, n, y), count in direct.items():
        require(count == 1)
        z, q = x, 0
        for _ in range(n):
            q += z % 2
            z = step(z)
        require(z == y)
        a = Fraction(3**q, 2**n)
        require(0 <= y - a*x < 80)
        slope += a
        physical += Fraction(y, x)
    require(0 < slope < physical)
    print("Passages", len(direct), "sum of slopes", slope,
          "physical weight sum (rounded)", round(float(physical), 6))


if __name__ == "__main__":
    check_edges()
    check_passage()
