"""Finite closure of additional equalities under the two digit operations.

The vertices represent tails f(3**q*n+r) of a T-invariant label.
The seed is hypothetical, never inferred from a finite sample of f.
"""


def shortcut(x):
    return (3*x+1)//2 if x & 1 else x//2


def closure(cap, seed, reverse):
    states = [(q, r) for q in range(1, cap+1)
              for r in range(1, 3**q) if r % 3]
    index = {x: i for i, x in enumerate(states)}
    count = len(states)
    children = []
    for q, r in states:
        t = 3**q
        row = [index.get((q+(x & 1), shortcut(x))) for x in (r, r+t)]
        row += [index.get((q+1, r+t*d)) for d in range(3)]
        children.append(row)

    parent = list(range(count))
    size = [1]*count

    def root(i):
        while i != parent[i]:
            parent[i] = parent[parent[i]]
            i = parent[i]
        return i

    work = [(index[seed[0]], index[seed[1]])]
    while work:
        while work:
            i, j = work.pop()
            i, j = root(i), root(j)
            if i == j:
                continue
            if size[i] < size[j]:
                i, j = j, i
            size[i] += size[j]
            parent[j] = i
            # An undefined child means this representative would exceed
            # the cap. A defined child in the same class can still be used.
            for k, (x, y) in enumerate(zip(children[i], children[j])):
                if x is None:
                    children[i][k] = y
                elif y is not None:
                    work.append((x, y))
        if not reverse:
            break
        for first, end in ((0, 2), (2, 5)):
            seen = {}
            for i, row in enumerate(children):
                subset = row[first:end]
                if root(i) != i or None in subset:
                    continue
                key = tuple(map(root, subset))
                if key in seen:
                    work.append((seen[key], i))
                else:
                    seen[key] = i
    sizes = [len({root(index[q, r]) for r in range(1, 3**q) if r % 3})
             for q in range(1, cap+1)]
    return sizes


if __name__ == "__main__":
    for seed in (((4, 1), (4, 2)), ((4, 13), (5, 88)), ((5, 1), (5, 82)),
                 ((5, 10), (5, 65)), ((5, 10), (6, 14))):
        for cap in (7, 8, 9):
            fwd = closure(cap, seed, False)
            both = closure(cap, seed, True)
            assert all(x >= y for x, y in zip(fwd, both))
            print(seed, cap, "forward", fwd, "with reverse", both)
