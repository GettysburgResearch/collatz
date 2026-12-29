"""Exact arithmetic and short-word checks for Pressure.md (standard library)."""
from fractions import Fraction as Q


def edges(i):
    for e in ([0, 1] if i == 0 else [i % 2]):
        yield e, max(0, i - 1)
        if i <= 1:
            yield e + 2, 6


def verify():
    z, rho = Q(3, 2), Q(2569, 1000)
    v = [100000, 60000, 23365, 13648, 5314, 3104, 1209]
    for i, w in enumerate(v):
        if sum(z**k * v[j] for k, j in edges(i)) > rho * w:
            raise ValueError("bad row", i)
    if rho**50 >= Q(999, 500)**50 * z**31 or 3**620 >= 2**983:
        raise ValueError("bad exponent")


def ln(x):
    """Rational enclosure via log(x)=2*atanh((x-1)/(x+1))."""
    shift = 0
    while x < 1:
        x *= 2
        shift -= 1
    while x > 2:
        x /= 2
        shift += 1

    def series(r):
        h = (r - 1) / (r + 1)
        low = 2 * sum(h**i / i for i in range(1, 41, 2))
        err = 2 * h**41 / (41 * (1 - h * h))
        return low, low + err

    a, b = series(x)
    c, d = series(Q(2))
    return a + min(shift * c, shift * d), b + max(shift * c, shift * d)


def root():
    a, b = ln(Q(2))
    c, d = ln(Q(3))
    denominator = 10**12
    u = (a * denominator) // d
    if not b / c < Q(u + 1, denominator):
        raise ValueError("failed to bracket log3(2)")
    # H decreases in this interval, and all comparisons use natural logs.
    for t, n in [(4689458, 0), (4689459, 1)]:
        r = Q(t, 10**9)
        p = Q(u + n, denominator) - 2 * r
        if not Q(1, 2) < p < 1:
            raise ValueError("wrong entropy branch")
        ans = ((1 + r) * ln(1 + r)[1 - n] - r * ln(r)[n]
               - p * ln(p)[n] - (1 - p) * ln(1 - p)[n])
        if (n == 0 and ans >= a) or (n == 1 and ans <= b):
            raise ValueError("bad root bound", n)


def run_short():
    nodes = 0
    paths = [(x, 0) for x in range(1, 4097)]
    for _ in range(13):
        nxt = []
        for x, i in paths:
            ordinary = (x if x % 2 == 0 else 3 * x + 1)
            choices = dict(edges(i))
            for t in range(1 + int(ordinary % 128 == 0)):
                k = x % 2 + 2 * t
                y = (3**k * x + (3**k - 1) // 2) // 2
                nxt.append((y, choices[k]))
                nodes += 1
        paths = nxt
    return nodes


if __name__ == "__main__":
    verify()
    root()
    print("Pressure certificate passed. Tested transitions:", run_short())
