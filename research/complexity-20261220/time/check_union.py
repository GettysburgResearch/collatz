"""Replay UNION.md, including exact labels, sink doubling and least ancestors."""
from collections import Counter
from random import Random

from check_labels import labels
from check_search import advance, direct, require

STATS = Counter()


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def raw(paths):
    V, E, owner = set(), set(), {}
    for x, t in paths:
        y, a = x, 0
        seen = set()
        while y not in seen:
            V.add(y)
            owner[y] = min(owner.get(y, x), x)
            if a == t:
                break
            seen.add(y)
            z = step(y)
            E.add((y, z))
            a += 1
            y = z
    return V, E, owner


def graph(paths, budget=None):
    d = 1
    lengths = [int(t != 0) for x, t in paths]
    while True:
        STATS["rounds"] += 1
        supplied = [(x, z) for (x, t), z in zip(paths, lengths)]
        table, _ = labels(supplied)
        vertices = set(table.values())
        edges = {}
        for i, z in enumerate(lengths):
            for j in range(z):
                a, b = table[i, j], table[i, j+1]
                require(edges.setdefault(a, b) == b, "branching successor")
        initial = {table[i, 0]: x for i, (x, t) in enumerate(paths)}
        if budget is not None and len(vertices) > budget:
            return True, vertices, edges, initial

        sinks = vertices.difference(edges)
        jump = {u: (edges.get(u, u), int(u in edges)) for u in vertices}
        power = 1
        while power < len(vertices):
            jump = {u: (jump[v][0], a+jump[v][1]) for u, (v, a) in jump.items()}
            power *= 2
        extra = {}
        for i, (x, t) in enumerate(paths):
            v, a = jump[table[i, 0]]
            if v not in sinks:
                continue
            amount = d if t is None else min(d, max(0, t-a))
            if amount:
                require(a >= d, (a, d))
                extra[v] = max(extra.get(v, 0), amount)
        if not extra:
            return False, vertices, edges, initial
        require(sum(extra.values()) <= len(vertices), "extension bound")
        end = {table[i, z]: i for i, z in enumerate(lengths)}
        for sink, amount in extra.items():
            i = end[sink]
            lengths[i] += amount
            _, t = paths[i]
            STATS["past own budget"] += (t is not None and lengths[i] > t)
        d *= 2


def least(V, E, initial):
    powers = dict(E)
    D = 1
    answer = dict(initial)
    while D < len(V):
        result = dict(answer)
        for u, value in answer.items():
            v = powers[u]
            result[v] = min(result.get(v, value), value)
        answer = result
        powers = {u: powers[v] for u, v in powers.items()}
        D *= 2
    return answer


def replay(paths, budget=None):
    target, edges, owner = raw(paths)
    exceeded, V, E, initial = graph(paths, budget)
    require(exceeded == (budget is not None and len(target) > budget), "budget verdict")
    true = {(i, a): advance(paths[i][0], a)[0] for i, a in V}
    values = set(true.values())
    mapped = {(true[u], true[v]) for u, v in E.items()}
    require(len(V) == len(values), "distinct graph labels")
    if exceeded:
        require(values <= target and mapped <= edges, "budget overrun graph")
    else:
        require(values == target and mapped == edges, "requested graph")
        if all(t is None for _, t in paths):
            all_least = least(V, E, initial)
            require({true[u]: m for u, m in all_least.items()} == owner, "least ancestors")
    STATS["overruns" if exceeded else "completions"] += 1
    return values, owner


def check():
    rng = Random(248249)
    huge = 10**125
    for p in [
        [(1, 0), (1, 1), (2, huge)],
        [(1, huge), (2, None), (27, None), (5, 3), (1, 0)],
        [(97, 100), (146, 0), (73, 0), (110, 0), (55, 0)],
        [(2**100, huge), (2**23, 0), (2**87, huge), (2**98, 2)],
    ]:
        V, _ = replay(p)
        for B in (1, len(V)-1, len(V), len(V)+1):
            replay(p, B)
    for _ in range(60):
        p = [(rng.randrange(1, 1000), rng.choice((None, huge, rng.randrange(0, 100))))
             for _ in range(rng.randrange(1, 9))]
        replay(p)
        replay(p, rng.randrange(1, 150))
    n = 9
    paths = [(i, None) for i in range(1, 1 << n)]
    union, owner = replay(paths)
    strict = protected = 0
    for x, t in paths:
        trace = direct(x, n)
        if min(trace[1:]) > x:
            strict += 1
            protected += owner[trace[-1]] == x
    print("All starts below", 1 << n, "union size", len(union),
          "strict", strict, "least ancestors", protected)
    print("Finite union checks:", dict(STATS))
    require(STATS["past own budget"] > 0, "deadline reassignment untested")


if __name__ == "__main__":
    check()
