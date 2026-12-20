"""Check the finite merger certificate in BATCH.md with intentionally bad moduli."""

from collections import Counter, defaultdict
from random import Random

from check_search import advance, direct, require


def certify(paths, p):
    if p < 3 or p % 2 == 0:
        return "modulus", None
    size = sum(x.bit_length()+t for x, t in paths)
    rows, events = [], set()
    pred, succ = defaultdict(set), {}
    for x, t in paths:
        v = x % p
        row = [v]
        tape = advance(x, t)[2].to_bytes((t+7)//8, "little")
        for j in range(t):
            w = (tape[j//8] >> (j % 8)) & 1
            y = 3*v+1 if w else v
            v1 = (y + (y % 2)*p)//2 % p
            if succ.setdefault(v, v1) != v1:
                return "successor", None
            pred[v1].add(v)
            row.append(v1)
            v = v1
        events.update((row[0], row[-1]))
        rows.append(row)
    events.update(v for v in pred if len(pred[v]) >= 2)

    values, edges = {}, {}
    mass = 0
    for (x, _), row in zip(paths, rows):
        last, z = 0, x
        start = None
        for j, v in enumerate(row):
            if v not in events:
                continue
            if v not in values:
                z = advance(z, j-last)[0]
                last = j
                values[v] = z
                mass += z.bit_length()
                if mass > 6*size:
                    return "cap", None
            if start is not None:
                seg = (v, j-start)
                require(edges.setdefault(row[start], seg) == seg, ("segment", row, j))
            start = j
    require(set(values) == events, "missing representative")
    require(set(edges) == events.intersection(succ), "missing edge")
    require(sum(d for _, d in edges.values()) <= size, "edge budget")
    for (x, _), row in zip(paths, rows):
        if values[row[0]] != x:
            return "launch", None
    for u, (v, d) in edges.items():
        if advance(values[u], d)[0] != values[v]:
            return "segment", None
    return "accepted", rows


def battery(paths, moduli):
    true_rows = [direct(x, t) for x, t in paths]
    states = set(v for row in true_rows for v in row)
    counts = Counter()
    for p in moduli:
        valid = len({z % p for z in states}) == len(states)
        status, result = certify(paths, p)
        require(valid == (status == "accepted"), (p, valid, status))
        if valid:
            require(result == [[z % p for z in row] for row in true_rows], "wrong labels")
        counts[status] += 1
    return counts


def check():
    rng = Random(248)
    bad = Counter()
    for _ in range(120):
        paths = [(rng.randrange(1, 130), rng.randrange(19)) for _ in range(rng.randrange(1, 8))]
        bad.update(battery(paths, range(3, 182, 2)))
    cases = [
        [(1, 0), (2, 0), (1, 50), (2, 51), (1, 10), (4, 9)],
        [(3, 30), (10, 31), (13, 30), (5, 20), (27, 0), (27, 200)],
        [(k, 80) for k in range(1, 251)],
        [(1 << k, k+20) for k in range(1, 150)],
        [(rng.getrandbits(2048)+1, 3500) for _ in range(5)],
    ]
    for paths in cases:
        size = sum(x.bit_length()+t for x, t in paths)
        counts = battery(paths, [3, 9, 17, 1001, 65537, 2**61-1, 3*(2**61-1), 2**61+3, 3*(2**61+3)])
        bad.update(counts)
        require(counts["accepted"] > 0, "no successful modulus")
        print("N", size, "launches", len(paths), "checked", dict(counts))
    print("Full check:", dict(bad))
    require(all(bad[key] for key in ("launch", "segment", "successor", "accepted")),
            "missing cases")


if __name__ == "__main__":
    check()
