"""Finite proofs for the two bounded-run families of Ghost.md."""

from signed_potential import Potential, require


D = 88519643
M, N = 319204443, 505553659
P = Potential(D, 19, 30, M, 7100000000, {
    1472628443: 49, 1533374555: 50, 4424268871: 78})
R = Potential(D, 19, 30, N+D, 7100000000, {1965172715: 41})


def orbit(p, x):
    seen = {}
    path = []
    while x not in seen:
        require(len(path) < 1000 and x > D)
        seen[x] = len(path)
        path.append(x)
        x = p.step(x)
    return path[:seen[x]], path[seen[x]:]


def longest(path):
    return max(map(len, "".join(str(x % 2) for x in path).split("0")))


def check_basic(p, start, preperiod, max_run):
    initial, cycle = orbit(p, start)
    require(len(initial) == preperiod and len(cycle) == 30)
    require(sum(x % 2 for x in cycle) == 19)
    require(longest(initial + 2*cycle) == max_run)
    print("Ordinary prefix and cycle",
          "".join(str(x % 2) for x in initial),
          "".join(str(x % 2) for x in cycle))
    require(p.signature(start)[1] == 0)
    for c in p.anchors:
        pre, cyc = orbit(p, c)
        require(not pre and len(cyc) == 30 and sum(x % 2 for x in cyc) == 19)
    require(2**30 + D == 3**19)
    require(3**19 * 999**19 > 2**30 * 1000**19)
    require(start < 6*D)
    # At E=0 the peeled numerator Q is odd and H=(start-Q)/D is even.
    for h in range(2, 6, 2):
        sig = p.signature(start - h*D)
        require(sig is None or sig[1] != 0)
    return initial, cycle


def check_single():
    P.check(24)
    pre, cyc = check_basic(P, M, 19, 9)
    labels = set()
    history = pre + 2*cyc
    for i, x in enumerate(history):
        y = P.edit(x)
        c, w = P.signature(y)
        labels.add(c)
        require(w == P.signature(x)[1] - 19 + 30*(x % 2 + 2))
        left, loop = orbit(P, y)
        require(longest(history[:i+1] + left + 2*loop) <= 11)
    require(labels == set(P.anchors))


def sync(x):
    y, z = R.edit(x), R.step(x)
    diff = 2
    for t in range(1, 128):
        if y == z and diff == 0:
            return t
        diff += y % 2 - z % 2
        y, z = R.step(y), R.step(z)
    raise ValueError("no synchronization")


def check_spaced():
    R.check(33)
    pre, cyc = check_basic(R, N, 7, 12)
    eligible = set(pre + cyc)
    queue = list(eligible)
    reachable = set(eligible)
    clocks = []
    while queue:
        x = queue.pop()
        clocks.append(sync(x))
        y = R.edit(x)
        require(R.signature(y)[1] == R.signature(x)[1] - 19 + 30*(x % 2 + 2))
        for _ in range(113):
            reachable.add(y)
            y = R.step(y)
        for z in (y, R.step(x)):
            if z not in eligible:
                eligible.add(z)
                reachable.add(z)
                queue.append(z)
                require(len(eligible) <= 50)
    require(len(eligible) == 50 and max(clocks) == 127)
    print("Eligible, reachable, maximum sync clock", len(eligible), len(reachable), max(clocks))


if __name__ == "__main__":
    check_single()
    check_spaced()
