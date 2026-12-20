"""Finite checks for MATCHING.md. No asymptotic claim is tested numerically."""
from collections import Counter
from itertools import combinations
from math import log2
from random import Random


def require(condition, witness):
    if not condition:
        raise ArithmeticError(witness)


def positions(mask):
    return tuple(i for i in range(mask.bit_length()) if mask & (1 << i))


def mask_of(indices):
    return sum(1 << i for i in indices)


def intervals(indices):
    out = []
    for i in indices:
        if out and out[-1][1] == i:
            out[-1][1] += 1
        else:
            out.append([i, i+1])
    return out


def greedy(inputs, outputs, low, high):
    a = b = 0
    pairs = []
    while a < len(inputs) and b < len(outputs):
        i, j = inputs[a], outputs[b]
        if i-j < low:
            a += 1
        elif i-j > high:
            b += 1
        else:
            pairs.append((i, j))
            a += 1
            b += 1
    return pairs


def brute_matching(inputs, outputs, low, high):
    # Enumerate possible masks of used outputs without imposing an order.
    masks = {0}
    for i in inputs:
        old = list(masks)
        for j in outputs:
            if low <= i-j <= high:
                masks.update(m | (1 << j) for m in old if not (m >> j) & 1)
    return max(m.bit_count() for m in masks)


def check_greedy():
    words = [positions(i) for i in range(64)]
    trials = 0
    for inputs in words:
        for outputs in words:
            for low, high in combinations(range(-3, 6), 2):
                if high < 0:
                    continue
                edges = greedy(inputs, outputs, low, high)
                require(len(edges) == brute_matching(inputs, outputs, low, high),
                        (inputs, outputs, low, high))
                trials += 1
    return trials


def check_slack():
    rng = Random(20261220)
    r, g = 10, 2
    n = 800
    trials = 0
    for _ in range(100):
        t = rng.randrange(160, 1100)
        low = t-rng.randrange(100, t+1)
        floor = rng.randrange(10, 100)
        x_ends = sorted(rng.sample(range(n+1), 6))
        y_ends = sorted(rng.sample(range(floor, n+1), 6))
        inputs = [i for a, b in zip(x_ends[::2], x_ends[1::2]) for i in range(a, b)]
        spans = [(a, b) for a, b in zip(y_ends[::2], y_ends[1::2]) if b-a >= 8*r]
        outputs = [j for a, b in spans for j in range(a+3*r, b-3*r)]
        pairs = greedy(inputs, outputs, low, t)
        pieces = []
        for pos, (i, j) in enumerate(pairs):
            if pos == 0 or pairs[pos-1] != (i-1, j-1):
                col = 0
            if col == g:
                pieces.append([i, i+1])
            elif col > g:
                pieces[-1][1] += 1
            col = (col+1) % r
        for u, (k, _) in enumerate(pieces):
            base = max(floor, k-t)
            total = 0
            for a, b in pieces[u:]:
                # Full earlier pieces give the strongest test for fixed k,d.
                for d in range(a+1, b+1):
                    observed = sum(max(0, min(d-low, v)-max(base, l)) for l, v in spans)
                    require(observed >= total + d-a + g, (pieces, spans, k, d))
                    trials += 1
                total += b-a
    return trials


def iterate(x, t):
    y, q = x, 0
    for _ in range(t):
        if y & 1:
            y = (3*y+1) >> 1
            q += 1
        else:
            y >>= 1
    return y, q


def block(x, a, b):
    return (x >> a) % (1 << (b-a))


def check_collisions():
    n, t, E = 13, 6, 1
    counts = Counter()
    for I, J in [([1, 2, 3, 5, 6, 8, 9, 11], [2, 5, 9]),
                 ([8, 9, 10, 11], [1, 3, 7]),
                 ([0, 1, 3, 5, 6, 11], [1, 6, 9])]:
        prior = {}
        for x in range(1 << (n-1), 1 << n):
            y, q = iterate(x, t)
            e = (y << t) - 3**q*x
            if e > 1 << (E+t) or q == 0:
                continue
            key = (q, x & ~mask_of(I), y & mask_of(J))
            if key not in prior:
                prior[key] = (x, y, e)
                continue
            X, Y, e0 = prior[key]
            data = [(u, block(x, u, v)-block(X, u, v)) for u, v in intervals(I)]
            terms = [(u, d) for u, d in data if d]
            k = terms[0][0]
            a = max(E, k-t)
            gaps = intervals(i for i in range(a, n+t+2) if i not in J)
            U = sum(((3**q*d) << u) for u, d in terms)
            V = sum(((block(y, u, v)-block(Y, u, v)) << (u+t)) for u, v in gaps)
            R = e-e0 - ((block(y, 0, a)-block(Y, 0, a)) << t)
            require(U - V + R == 0, (x, X, U, V, R))
            if k >= t+E:
                require(R == 0 and e == e0, (x, X))
                counts["above"] += 1
            else:
                require(abs(R) <= 1 << (t+E+1), (x, X))
                counts["below"] += 1
            counts["nonzero_R"] += bool(R)
    require(min(counts[k] for k in ("above", "below", "nonzero_R")) > 0, counts)
    return dict(counts)


def entropy_examples():
    for n in (10, 14, 18):
        I = list(range(n//2, n//2+n//4))
        J = list(range(n//4))
        keep, observe = ~mask_of(I), mask_of(J)
        for t in (n//2, n, n+n//2):
            # Exact ceil((1 - log2(3)/2)t) by comparing integer powers.
            low = t-((3**t).bit_length()-1)//2
            pairs = greedy(I, J, low, t)
            image = Counter()
            for x in range(1 << (n-1), 1 << n):
                y, _ = iterate(x, t)
                image[x & keep, y & observe] += 1
            require(sum(image.values()) == 1 << (n-1), (n, t))
            residual = sum(k*log2(k) for k in image.values()) / (1 << (n-1))
            print(f"n={n}, t={t}, K={len(pairs)}, H={len(I)-residual:.5f}, "
                  f"largest list={max(image.values())}")


if __name__ == "__main__":
    print("Greedy versus exhaustive matching:", check_greedy())
    print("Trimmed support inequalities:", check_slack())
    print("Actual colliding pairs:", check_collisions())
    entropy_examples()
