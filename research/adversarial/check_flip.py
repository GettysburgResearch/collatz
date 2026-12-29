"""Exact finite automata and ordinary realizations for Flip.md.
Python 3.10+, standard library. All checks use integer arithmetic.
"""
from collections import deque
from functools import cache


@cache
def p(i):
    """floor(i log_2(3)); nonzero negative i needs the strict ceiling."""
    return (3**i).bit_length()-1 if i >= 0 else -(3**(-i)).bit_length()


def a(i):
    return p(i+1)-p(i)


def low(i):
    return 0 if i == 2 or a(i-1) == a(i-2) == 2 else 1


def ord2(n):
    assert n
    return (n & -n).bit_length()-1


def fits(d, l, m):
    if not d:
        return False
    return ord2(d) > l if l == m else ord2(d) == min(l, m)


CENTER = (1, 3, 0)


def label(i, reverse):
    return (a(-i-1), low(-i-1)) if reverse else (a(i), low(i+1))


def windows(n, reverse):
    """All regular length-n windows, enumerated at the rotation cuts."""
    cuts = range(-n-2, 1) if reverse else range(-1, n+1)
    result = set()
    for cut in cuts:
        row = []
        for j in range(n):
            i = -cut - 1 - j if reverse else -cut + j
            z = i if reverse else i+1
            row.append((a(i), int(not (a(z-1) == a(z-2) == 2))))
        result.add(tuple(row))
    return result


@cache
def step(state, direction, exp, floor):
    d, l, m = state
    reverse = direction < 0
    cap = 8 if reverse else 10
    out = []
    for r in range(floor, 4):
        for s in range(floor, 4):
            if reverse:
                if l < r + 1 - exp or m < s + 1 - exp:
                    continue
                u, rem = divmod((d << exp) - (1 << s) + (1 << r), 3)
            else:
                if r < l + 1 - exp or s < m + 1 - exp:
                    continue
                u, rem = divmod(3*d + (1 << m) - (1 << l), 1 << exp)
            if not rem and abs(u) <= cap and fits(u, r, s):
                out.append((u, r, s))
    return tuple(out)


def check_graph(reverse):
    length = 3 if reverse else 5
    start = 0 if reverse else 2
    direction = -1 if reverse else 1
    words = windows(length, reverse)
    states = frozenset({CENTER})

    def advance(S, letter):
        return frozenset(v for s in S for v in step(s, direction, *letter))

    for j in range(start):
        states = advance(states, label(j, reverse))
        assert states
    first = tuple(label(i, reverse) for i in range(start, start+length))
    assert first in words
    queue = deque([(states, first)])
    seen = set(queue)
    while queue:
        S, w = queue.popleft()
        T = advance(S, w[0])
        assert T
        successors = [v for v in words if v[:-1] == w[1:]]
        assert successors
        for v in successors:
            if (T, v) not in seen:
                seen.add((T, v))
                queue.append((T, v))
    return len(words), len(seen)


def track(size, reverse):
    direction = -1 if reverse else 1
    layers = [{CENTER: None}]
    for j in range(size):
        new = {}
        for s in sorted(layers[-1]):
            for v in step(s, direction, *label(j, reverse)):
                new.setdefault(v, s)
        assert new
        layers.append(new)
    cur = min(layers[-1])
    path = {}
    for j in range(size, -1, -1):
        path[direction*j] = cur
        cur = layers[j][cur]
    assert path[0] == CENTER
    return path


def construct(left, right):
    assert left >= 0 and right >= 2
    states = track(left+1, True) | track(right, False)
    # Backward propagation of a compatible terminal residue modulo 16.
    d, l, m = states[right]
    v = next(x for x in range(1, 16)
             if x+d and ord2(x) == l and ord2(x+d) == m)
    mod = 16
    for j in range(right-1, -1, -1):
        mod <<= a(j)
        v = ((v << a(j)) - (1 << states[j][1])) * pow(3, -1, mod) % mod
    assert ord2(v) == 3
    v //= 8
    mod //= 8
    assert mod == 2**(p(right)+1)
    # Carry an arbitrary starting value at the spare date up to the center.
    trits = 3**(left+1)
    w = 0
    for j in range(-left-1, 0):
        w = (3*w + (1 << states[j][1])) * pow(2, -a(j), trits) % trits
    w = w * pow(8, -1, trits) % trits
    residue = v + mod*((w-v)*pow(mod, -1, trits) % trits)
    N = left + right
    bound = 1024*(N+1)*3**N
    M = bound + (residue-bound) % (mod*trits)
    assert M <= 1026*(N+1)*3**N

    X = {0: 8*M}
    for j in range(right):
        X[j+1], rem = divmod(3*X[j] + (1 << states[j][1]), 1 << a(j))
        assert not rem
    for j in range(-1, -left-2, -1):
        X[j], rem = divmod((X[j+1] << a(j)) - (1 << states[j][1]), 3)
        assert not rem
    x, y = {}, {}
    for j in range(-left-1, right+1):
        d, l, m = states[j]
        assert ord2(X[j]) == l and ord2(X[j]+d) == m
        x[j], y[j] = X[j] >> l, (X[j]+d) >> m
        assert min(l, m) >= low(j)
        if j >= -left:
            for arm in (x, y):
                z = 3*arm[j-1]+1
                assert z >> ord2(z) == arm[j]
                assert M <= arm[j] <= 9*M+2 and arm[j] % 3
    assert x[0] == M and y[0] == 8*M+1 and y[2] == 9*M+2
    assert len({v[j] for v in (x, y)
                for j in range(-left, right+1)}) == 2*(N+1)
    return M


if __name__ == "__main__":
    assert check_graph(False) == (7, 29)
    assert check_graph(True) == (6, 45)
    print("regular windows, reachable vertices: forward (7,29), backward (6,45)")
    for left, right in [(0, 2), (3, 5), (12, 12), (60, 100), (400, 400)]:
        M = construct(left, right)
        print(left, right, "bits:", M.bit_length(), "M:", M if left <= 12 else "...")
