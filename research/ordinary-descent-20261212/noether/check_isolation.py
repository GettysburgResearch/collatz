"""Exact, bounded tests for ISOLATION.md. Run with Python 3.10 or later."""
from itertools import combinations
from random import Random


def require(value, message):
    if not value:
        raise ArithmeticError(message)


def advance(pair, e):
    g, b = pair
    n = b + 3**g * e
    return (g + 1, (3*n + 1)//2) if n % 2 else (g, n//2)


def family(k):
    active = {(0, 0)}
    for _ in range(k):
        active = {advance(a, e) for a in active for e in (0, 1)}
    return sorted(active)


def replay(original, word):
    current = list(original)
    for e in word:
        current = [advance(item, e) for item in current]
    return current


def pairword(low, high):
    """Produce ordinary digits joining just two branches."""
    word = []

    def run(e):
        nonlocal low, high
        low, high = advance(low, e), advance(high, e)
        word.append(e)

    if low[0] > high[0]:
        low, high = high, low
    while low[0] < high[0]:
        c = high[1] - 3**(high[0] - low[0]) * low[1]
        run((low[1] + (c == 0 or c % 2)) % 2)
    while low != high:
        if low[1] > high[1]:
            low, high = high, low
        c = high[1] - low[1]
        if c == 1:
            r = (4 - low[1]) * pow(3**low[0], -1, 8) % 8
            for i in range(3):
                run((r >> i) % 2)
        elif c % 2 == 0:
            run(low[1] % 2)
        else:
            run((low[1] + (c % 4 == 1)) % 2)
            if low[0] > high[0]:
                low, high = high, low
            run((low[1] + 1) % 2)
    return word


def isolated(source):
    """Isolate the first (least-grade) member, testing actual remaining gaps.

    K is increased adaptively. This does not search the full binary tree.
    """
    basis = list(source)
    whole = []
    while len(basis) >= 2:
        K = 4
        while True:
            current = basis[:]
            word = []

            def step(e):
                current[:] = [advance(item, e) for item in current]
                word.append(e)

            def protect(p):
                step((current[0][1] + p) % 2)

            def done():
                if min(x[0] for x in current[1:]) <= current[0][0]:
                    return False
                return len(current) == 2 or len(set(current[1:])) < len(current) - 1

            for _ in range(K):
                protect(0)
            if done():
                break
            if min(x[0] for x in current[1:]) <= current[0][0]:
                K *= 2
                continue
            current[1:] = sorted(current[1:])
            i = 1
            if len(current) >= 4 and 3*(current[2][0]-current[1][0]) > K:
                i += 1
            j = i + 1
            while current[i][0] < current[j][0]:
                ga, ba = current[0]
                gb, bb = current[i]
                gc, bc = current[j]
                h, g = gc-gb, gb-ga
                require(g > 0, "protected lower gap vanished")
                d = bc - bb - ba * 3**g * (3**h - 1)
                if d == 0:
                    if (ba-bb) % 2:
                        protect(0)
                    protect(1)
                while (current[i][1] - current[j][1]) % 2 == 0:
                    protect(0)
                step((current[i][1] + 1) % 2)
                require(current[j][0]-current[i][0] == h-1, "gap did not drop")
                require(current[i][0]-current[0][0] >= g, "lost protection")
                require(current[0][0] <= ga+2, "spent more than two odd steps")
            if done():
                break
            start = current[:]
            orientations = set()
            c = abs(start[i][1] - start[j][1])
            for tick in range(10*(1+c.bit_length())):
                ext = pairword(current[i], current[j])
                trial = replay(current, ext)
                if min(item[0] for item in trial[1:]) > trial[0][0]:
                    for e in ext:
                        step(e)
                    break
                pattern = tuple(b % 2 for _, b in current)
                step(int(pattern in orientations))
                orientations.symmetric_difference_update({pattern})
                require(all(abs(2*(a[0]-b[0])-tick-1) <= len(orientations)
                            for a, b in zip(current, start)), "balance failed")
            if done():
                break
            K *= 2
            require(K <= 8192, "finite test K limit")
        whole.extend(word)
        basis = [current[0]] + sorted(set(current[1:]))
        if len(basis) <= 2:
            break
    survivors = replay(source, whole)
    require(len(set(survivors[1:])) <= 1, "other branches did not merge")
    require(all(x[0] > survivors[0][0] for x in survivors[1:]), "grade failed")
    return whole


def checks():
    tests = longest = 0
    # Every triple, every eligible choice of the protected member at depth 4.
    trials = list(combinations(family(4), 3))
    # Several many-arm trials at larger depths, drawn with a fixed seed.
    rng = Random(17791)
    for _ in range(100):
        trials.append(tuple(sorted(rng.sample(family(7), rng.randrange(4, 10)))))
    for trial in trials:
        for first in trial:
            if first[0] != trial[0][0]:
                continue
            word = isolated((first,) + tuple(x for x in trial if x != first))
            tests += 1
            longest = max(longest, len(word))
    print("isolation trials", tests, "largest tested witness length", longest)


def rank(k, columns):
    """Check actual binary row ranks modulo two for the visit-to-5 observable."""
    cap = (columns+1) * 2**k
    values = bytearray(cap+1)
    values[1], values[5] = 1, 2

    def visit(n):
        path = []
        while n > cap or not values[n]:
            path.append(n)
            require(len(path) < 5000, "finite trajectory limit")
            n = (3*n+1)//2 if n%2 else n//2
        v = values[n]
        for m in path:
            if m <= cap:
                values[m] = v
        return v-1

    reps = {(0, 0): 0}
    # Raw source rows must be used for a finite-defect observable.
    for t in range(k):
        reps = {advance(ai, e): p + (e << t)
                for ai, p in reps.items() for e in (0, 1)}
    base = {}
    for p in reps.values():
        row = sum(visit((z << k) + p) << (z-1) for z in range(1, columns+1))
        # The only defective source is 5. All first k steps have source >5
        # on this tail, so columns z=1,2,...,5 are cleared.
        row = row >> 5
        while row:
            lead = (row & -row).bit_length()-1
            if lead not in base:
                base[lead] = row
                break
            row ^= base[lead]
    require(len(base) == len(reps), "need more columns in this test")
    print("depth", k, "affine branches", len(reps), "rank mod 2", len(base),
          "least final z from z=6", max(base)+6)


if __name__ == "__main__":
    checks()
    for k in (4, 6, 8, 10):
        rank(k, 1200)
