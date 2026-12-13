"""Exact finite hit and per-grade class tests for CAPTURE."""

from collections import Counter
from itertools import product


def require(ok):
    if not ok:
        raise AssertionError("capture control failed")


def output(a, bits):
    u = a
    for i, b in enumerate(bits):
        u = 3**b * u + b * 2**i
    return u


def membership():
    checks = arrivals = 0
    negative = {0: {-1}}
    for s in range(1, 10):
        negative[s] = {output(-1, w) for w in product((0, 1), repeat=s)}
        for a in range(1, 9):
            for w in product((0, 1), repeat=s):
                u = output(a, w)
                c = min(s, (u & -u).bit_length() - 1)
                in_orbit = (u >> c) in negative[s - c]
                require((u in negative[s]) == in_orbit)
                earlier = output(a, w[:-1]) in negative[s-1]
                require(not earlier or in_orbit)
                arrivals += in_orbit and not earlier
                checks += 1
    return checks, arrivals


def classes():
    tests = counts = 0
    for s in range(1, 8):
        seeds = (-2, -1, 0, 4)
        targets = {output(b, w) for b in seeds for w in product((0, 1), repeat=s)}
        mod = 2**s
        for g in range(-1, s+2):
            totals = Counter()
            for z in range(mod):
                found = set()
                for d in range(g-s, g+1):
                    for b in seeds:
                        x = b + pow(3, d, mod) * z
                        word = []
                        for _ in range(s):
                            bit = x & 1
                            word.append(bit)
                            x = (3**bit * x + bit) // 2
                        if d + sum(word) == g:
                            found.add(output(b, word))
                matching = {u for u in targets if (u + pow(3, g, mod)*z) % mod == 0}
                require(found == matching)
                totals[z & 1] += len(found)
                tests += 1
            require(totals == Counter(u & 1 for u in targets))
            counts += 1
    return tests, counts


if __name__ == "__main__":
    paths, hits = membership()
    clouds, grades = classes()
    print("capture", paths, "paths", hits, "first arrivals",
          clouds, "clouds", grades, "fixed-grade totals")
