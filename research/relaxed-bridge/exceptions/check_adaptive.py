"""Replay Adaptive §4 under the local constant test. Python standard library."""


def ordinary(label):
    x, grade = label
    if x % 2:
        return (3*x+1)//2, grade+1
    return x//2, grade


def edit(label):
    w, grade = label
    return 9*w+2, grade+2


def tree(launch, d, horizon):
    # Each edge stores the two current states and grades, plus age.
    root = (launch, 0)
    edges = []
    direct = {root}
    totals = [0, 0, 0, 0]
    for _ in range(horizon):
        ordinary_states = {ordinary(z) for z in direct}
        direct = ordinary_states | {edit(z) for z in ordinary_states if z[0] % (1 << d) == 0}

        root = ordinary(root)
        propagated = []
        births = []
        if root[0] % (1 << d) == 0:
            births.append((root, edit(root), 0))
        for old_parent, old_child, age in edges:
            parent = ordinary(old_parent)
            child = ordinary(old_child)
            age += 1
            if parent == child:
                totals[0] += 1
                if child[0] % (1 << d) == 0:
                    totals[1] += 1  # birth at an exact merger is handled higher up
                continue
            propagated.append((parent, child, age))
            if child[0] % (1 << d) == 0:
                totals[2] += 1
                assert age >= d-1
                totals[3] += int(age == d-1)
                births.append((child, edit(child), 0))
        edges = propagated + births
        assert direct == {root} | {child for _, child, _ in edges}
    return totals


if __name__ == "__main__":
    for d in range(2, 6):
        counts = [0, 0, 0, 0]
        for x in range(1, 513):
            events = tree(x, d, 24)
            counts = [a+b for a, b in zip(counts, events)]
        print(f"d={d} 12288 comparisons passed. Merges, eligible merges, children, overlaps: {counts}")

    for d, x, n in [(3, 11952, 17), (4, 28512, 30), (5, 57024, 31), (6, 385152, 29)]:
        assert tree(x, d, n)[1] > 0
    print("Four exact-merger birth cases passed.")
