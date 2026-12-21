"""Exact two-clock and ternary-cylinder checks. Python 3.10+, no packages.

Run python3 check_full.py. Tests all launches 1 through 2**n-1 for
each n=1,...,14 and cross-checks the first 8 depths by direct intersections.
"""
from collections import Counter


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def path(x, n):
    visits = [x]
    for _ in range(n):
        visits.append(step(visits[-1]))
    return visits


def brute(paths, n):
    early, both = set(), set()
    for x in range(1, 1 << n):
        prior = {y for i in range(1, x) for y in paths[i]}
        if prior.isdisjoint(paths[x]):
            both.add(x)
        if all(paths[x][i] not in paths[m][:i+1]
               for m in range(1, x) for i in range(n+1)):
            early.add(x)
    return early, both


def chains(n, paths):
    # least_any[y] pairs the least launch hitting y by time n
    # with the first hitting date from that launch.
    least_any = {}
    first_date = {}
    early, both, next_link = set(), set(), {}
    for x in range(1, 1 << n):
        if all(first_date.get(y, n+1) > i for i, y in enumerate(paths[x])):
            early.add(x)
            meetings = [(least_any[y][0], least_any[y][1], i)
                        for i, y in enumerate(paths[x]) if y in least_any]
            if meetings:
                m, j, i = min(meetings)
                assert m in early and m < x and 0 <= i < j <= n
                assert paths[x][i] == paths[m][j]
                assert paths[m][n] == paths[x][n-(j-i)]
                next_link[x] = m, j-i
            else:
                both.add(x)
        for i, y in enumerate(paths[x]):
            least_any.setdefault(y, (x, i))
            first_date[y] = min(first_date.get(y, n+1), i)
    if n <= 8:
        assert (early, both) == brute(paths, n)
    for i in range(n+1):
        assert len({paths[x][i] for x in early}) == len(early)
    occupied = set()
    by_terminal = Counter()
    max_links = 0
    for x in early:
        z = x
        delay = links = 0
        while z in next_link:
            z, d = next_link[z]
            delay += d
            links += 1
        assert z in both
        assert path(z, n+delay)[-1] == paths[x][-1]
        assert (z, delay) not in occupied
        occupied.add((z, delay))
        by_terminal[z] += 1
        max_links = max(max_links, links)
    strict = {x for x in both if min(paths[x][1:]) > x}
    return early, both, strict, max_links, max(by_terminal.values())


def check_cylinders(n, paths, early):
    # Compare actual preferred words with eligibility against all histories.
    # Tuple order is the exact integer order of multiplier (scaled by 2**n),
    # followed by the intercept (needed only for a score tie).
    p3 = [3**q for q in range(n+1)]
    best_exact = {}
    best_below = {}
    full = {}
    for l in range(n+1):
        for x in range(1 << l):
            q = sum(y % 2 for y in paths[x][:l])
            r = paths[x][l] % p3[q]
            a = p3[q] << (n-l)
            b = (paths[x][l] << l) - p3[q] * x
            key = (a, b)
            best_exact[q, r] = max(key, best_exact.get((q, r), (0, 0)))
            for j in range(q+1):
                cell = (j, r % p3[j])
                best_below[cell] = max(key, best_below.get(cell, (0, 0)))
            if l == n:
                full[key] = (x, q, r)
    assert len(full) == 1 << n
    universal = set()
    for key, (x, q, r) in full.items():
        other = max([best_below[q, r]] +
                    [best_exact.get((j, r % p3[j]), (0, 0)) for j in range(q)])
        if other == key:
            assert x in early
            assert all(paths[x][i] > x for i in range(1, n+1))
            universal.add(x)
    return universal


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O so assertions are active.")
    print(" n universal early both strict top_strict links multiplicity")
    for n in range(1, 15):
        paths = [path(x, n) for x in range(1 << n)]
        early, both, strict, lmax, count = chains(n, paths)
        universal = check_cylinders(n, paths, early)
        upper = sum(x >= 1 << (n-1) for x in strict)
        print(f"{n:2} {len(universal):9} {len(early):5} {len(both):4} "
              f"{len(strict):6} {upper:10} {lmax:5} {count:12}")
