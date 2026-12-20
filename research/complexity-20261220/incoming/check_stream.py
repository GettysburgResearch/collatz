"""Exact finite checks for STREAM.md. No unbounded-time claims from this script."""
from itertools import product
from collections import defaultdict
from check_signed import decode, numerator, require, run


def step(state, a):
    """State (s,D) means 3^(-s)_+ B = 3^(s)_+ A + D."""
    s, d = state
    b = (a+d) & 1
    r = s+b-a
    e = 3**(max(-r, 0)-max(-s, 0)+b)*d + b*3**max(-r, 0)-a*3**max(r, 0)
    require(e % 2 == 0)
    return (r, e//2), b


def state_after(w):
    state = (-1, -2)
    for a in w:
        state, _ = step(state, a)
    return state


def check_decoder(h):
    for tail in product((0, 1), repeat=h-2):
        w = (1, 0)+tail
        one = decode(h, numerator(w), sum(w)+1) is not None
        require(one == (state_after(w) == (0, 0)))


def count_pairs(h):
    """Exact distinct residual functions for one cut via backward minimization."""
    root = (1, 0)
    layers = [{state_after(root)}]
    for _ in range(2, h):
        layers.append({step(p, a)[0] for p in layers[-1] for a in (0, 1)})
    residual = {p: int(p == (0, 0)) for p in layers[-1]}
    widths = []
    for k in reversed(range(len(layers)-1)):
        keys = {p: tuple(residual[step(p, a)[0]] for a in (0, 1))
                for p in layers[k]}
        ids = {key: i for i, key in enumerate(set(keys.values()))}
        residual = {p: ids[key] for p, key in keys.items()}
        widths.append((len(ids), k+2))
    return max(widths)


def groups(m, j):
    start = (1, 0, 1, 0, 0, 0)+(0,)*(2*j)
    init = state_after(start)
    require(init == (j, 1))
    by_counts = defaultdict(dict)
    for w in product((0, 1), repeat=m):
        state = init
        v = []
        for bit in w:
            state, b = step(state, bit)
            v.append(b)
        s, d = state
        a, b = sum(w), sum(v)
        require(s == j+b-a)
        require((d << m) == 3**b + (numerator(v)+3**b)
                - 3**s*(numerator(w)+3**a))
        residue = d % 2**s
        if residue in by_counts[a, b]:
            return None
        by_counts[a, b][residue] = (start+w, state)
    return max(by_counts.values(), key=len)


def separate(item1, item2):
    """Greedy deterministic continuation in the small examples."""
    w1, p1 = item1
    w2, p2 = item2
    s, d1 = p1
    d2 = p2[1]
    cont = []

    def append(a):
        nonlocal p1, p2
        cont.append(a)
        p1, _ = step(p1, a)
        p2, _ = step(p2, a)

    # Keep B1 even, then check the forced gap difference.
    for _ in range(s):
        append(p1[1] & 1)
    require(p2[0]-p1[0] == sum(run(d2-d1, s)[1]) > 0)
    # Try deterministic time to tie and deterministic tie repairs.
    for _ in range(10*s):
        r, d = p1
        if p1 == (0, 0):
            break
        if r == 0:
            append(int(d < 0 and d % 2))
        elif r > 0:
            append(d % 2)
        else:
            append(0)
    require(p1 == (0, 0))
    if p2 == (0, 0):
        return False
    for w, answer in ((w1, True), (w2, False)):
        w += tuple(cont)
        require((decode(len(w), numerator(w), sum(w)+1) is not None) == answer)
    return True


if __name__ == "__main__":
    for h in range(2, 14):
        check_decoder(h)
    print("length   maximum_width   cut")
    for h in (8, 12, 16, 20, 24):
        width, cut = count_pairs(h)
        print(h, width, cut)
    print("m   j   largest_group   greedy_separations   ordered_pairs")
    for m in range(3, 10):
        j = 16*m
        entries = groups(m, j)
        if entries is None:
            j = 20*m
            entries = groups(m, j)
        require(entries is not None)
        pool = list(entries.values())
        total = sum(separate(p, q) for p in pool for q in pool if p != q)
        print(m, j, len(pool), total, len(pool)*(len(pool)-1))

