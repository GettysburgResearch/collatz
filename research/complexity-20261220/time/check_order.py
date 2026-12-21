"""Finite replay of ORDER.md. Python collections stand in for tape sorts."""
from collections import Counter, defaultdict
from dataclasses import dataclass
from random import Random

from check_labels import normalize
from check_search import advance, direct, require

STATS = Counter()


class Inconsistent(Exception):
    pass


def offsets(vertices, edges):
    graph = defaultdict(list)
    for x, y, ds, dq in edges:
        graph[x].append((y, ds, dq))
        graph[y].append((x, -ds, -dq))
    answer = {}
    for root in vertices:
        if root in answer:
            continue
        answer[root] = root, 0, 0
        queue = [root]
        for x in queue:
            _, s, q = answer[x]
            for y, ds, dq in graph[x]:
                value = root, s+ds, q+dq
                if y not in answer:
                    answer[y] = value
                    queue.append(y)
                elif answer[y] != value:
                    raise Inconsistent
    return answer


def parities(x, t):
    tape = advance(x, t)[2].to_bytes((t+7)//8, "little")
    return [(tape[i//8] >> (i % 8)) & 1 for i in range(t)]


def affine(word):
    if not word:
        return 0, 0
    if len(word) == 1:
        return word[0], word[0]
    h = len(word)//2
    x, i = affine(word[:h])
    y, j = affine(word[h:])
    return x*3**j+(y << h), i+j


def clusters(paths, words, p):
    records = []
    for i, ((x, t), w) in enumerate(zip(paths, words)):
        h, d = normalize(x, 0, p)
        for a in range(t+1):
            # Materialize an upper endpoint only for this finite test.
            records.append((h << d, (i, a)))
            if a < t:
                z = (3 if w[a] else 1)*h
                h, d = normalize(z, d-1, p) if d else normalize((z+w[a])//2, 0, p)
    records.sort()
    epsilon_den = 1 << (p//2)
    result = []
    previous = 0
    for A, key in records:
        if A*(epsilon_den-1) > previous*epsilon_den:
            result.append([])
        result[-1].append((A, key))
        previous = A
    return result


@dataclass
class Row:
    q: int
    bits: list
    targets: list
    group: int = 0
    offset: int = 0


def clipped(entries, r, divisor=1):
    # Entries have form (parent group, translated numerator, row).
    entries.sort(key=lambda e: e[:2])
    out = []
    group = -1
    threshold = divisor << (16*r)
    prev = None
    for old, key, row in entries:
        if prev is None or prev[0] != old or key-prev[1] > threshold:
            if prev is not None:
                STATS["large gaps"] += 1
            group += 1
            origin = key
        row.group = group
        row.offset, rem = divmod(key-origin, divisor)
        require(rem == 0, "nonintegral normalized gap")
        out.append(row)
        prev = old, key
    return out


def descend(r, rows, out):
    STATS["squares"] += 1
    if r == 1:
        for row in rows:
            require(len(row.targets) == 1, ("leaf", row))
            _, _, key = row.targets[0]
            out[key] = row.group, row.offset
        STATS["multiple leaves"] += int(len(rows) > 1)
        STATS["distinct close rows"] += max(0, len({(z.group, z.offset) for z in rows})-1)
        return
    M = max(row.q for row in rows)
    h = r//2
    pieces = defaultdict(list)
    for row in rows:
        sub = defaultdict(list)
        for s, q, key in row.targets:
            require(0 <= s < r and 0 <= q < r, (r, s, q))
            sub[s//h, q//h].append((s % h, q % h, key))
        for (i, j), targets in sub.items():
            d = h*i
            C, delta = affine(row.bits[:d])
            child = Row(row.q+delta, row.bits[d:d+h], targets)
            pieces[i, j].append((child, row.group, row.offset, C))
    for (i, j), piece in pieces.items():
        d = h*i
        M1 = max(z.q for z, _, _, _ in piece)
        v = max(0, M-M1)
        STATS["negative shifts"] += (v > 0)
        candidates = []
        for z, group, diff, C in piece:
            require(0 <= M1-z.q <= r, "clock spread")
            score = diff*3**(M1-M+v) + C*3**(M1-z.q+v)
            candidates.append((group, score, z))
        child_rows = clipped(candidates, h, (3**v) << d)
        descend(h, child_rows, out)


def scale(paths, words, targets, h, out):
    R = h//4
    blocks = defaultdict(list)
    edges = []
    for cluster in targets:
        pivot = None
        for key in cluster:
            i, a = key
            base = a-a % R
            block = i, base
            s, q = a-base, sum(words[i][base:a])
            blocks[block].append((s, q, key))
            if pivot is not None:
                b0, s0, q0 = pivot
                edges.append((b0, block, s0-s, q0-q))
            else:
                pivot = block, s, q
    shift = offsets(blocks, edges)
    STATS["edges"] += len(edges)
    STATS["offsets"] += sum((s, q) != (0, 0) for _, s, q in shift.values())

    starts = {}
    last = None
    for i, a in sorted(blocks):
        if i != last:
            last, date, z = i, 0, paths[i][0]
        z = advance(z, a-date)[0]
        date = a
        starts[i, a] = z

    squares = defaultdict(lambda: defaultdict(list))
    for block, occurrences in blocks.items():
        root, u, v = shift[block]
        for s, q, key in occurrences:
            squares[root, (s+u)//R, (q+v)//R][block].append(((s+u) % R, (q+v) % R, key))
    for (_, clock, _), active in squares.items():
        raw = []
        for block, group in active.items():
            i, base = block
            tape = words[i][base:base+R]
            _, u, v = shift[block]
            d = clock*R-u
            z = starts[block]
            if d < 0:
                z <<= -d
                tape = [0]*(-d)+tape
                STATS["padding"] += 1
            else:
                z, q, _ = advance(z, d)
                v += q
                tape = tape[d:]
            row = Row(v, (tape+[0]*R)[:R], group)
            raw.append((row, z))
        M = max(row.q for row, z in raw)
        entries = [(0, z*3**(M-row.q), row) for row, z in raw]
        descend(R, clipped(entries, R), out)


def ordered(paths):
    words = [parities(x, t) for x, t in paths]
    n = sum(x.bit_length()+t for x, t in paths)
    p = 32*(n+1).bit_length()+32
    while True:
        part = clusters(paths, words, p)
        by_scale = defaultdict(list)
        coarse, local = {}, {}
        for index, cluster in enumerate(part):
            h = 1 << (cluster[0][0].bit_length().bit_length()-1)
            keys = []
            for A, key in cluster:
                coarse[key] = index
                if h <= p//16:
                    local[key] = 0, A
                else:
                    keys.append(key)
            if keys:
                by_scale[h].append(keys)
        try:
            for h, groups in by_scale.items():
                scale(paths, words, groups, h, local)
        except Inconsistent:
            p *= 2
            STATS["retries"] += 1
            continue
        return {key: (index, local[key]) for key, index in coarse.items()}


def dense(view):
    order = {z: j for j, z in enumerate(sorted(set(view.values())))}
    return {i: order[z] for i, z in view.items()}


def check():
    rng = Random(248)
    common = (1 << 701)+rng.getrandbits(700)
    xs = [common + j for j in range(24)]
    # Distinct nearby values and true mergers, also at different clock origins.
    shifted = [(advance(x, shift)[0], 128) for x, shift in zip(xs, range(0, 72, 3))]
    cases = [
        [(k, 60) for k in range(1, 131)],
        [(rng.getrandbits(70)+1, rng.randrange(70)) for _ in range(40)],
        [(x, 180) for x in xs]+shifted,
        [(common + (v << 132), 120) for v in (1, 2, 3, 4, 8)],
        [(2**j, 420) for j in range(230, 390, 11)],
        [(2**384-1, 674), (2**430-1, 892), (2**780+1, 1000), (2**511, 512)],
    ]
    for paths in cases:
        actual = dense(ordered(paths))
        expected = dense({(i, a): y for i, (x, t) in enumerate(paths)
                          for a, y in enumerate(direct(x, t))})
        require(actual == expected, next(((k, v, actual.get(k))
                                          for k, v in expected.items() if actual.get(k) != v),
                                         "extraneous rank"))
        print("launches", len(paths), "dates", len(expected), "distinct", len(set(expected.values())))
    try:
        offsets([1, 2, 3], [(1, 2, 1, 0), (2, 3, 1, 0), (3, 1, -2, 1)])
    except Inconsistent:
        pass
    else:
        raise ArithmeticError("inconsistent count cycle accepted")
    needed = ("negative shifts", "large gaps", "distinct close rows", "padding", "offsets")
    require(all(STATS[k] for k in needed), dict(STATS))
    print("Internal checks:", dict(STATS))


if __name__ == "__main__":
    check()
