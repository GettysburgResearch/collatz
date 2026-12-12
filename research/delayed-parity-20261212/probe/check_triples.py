"""Complete small searches in the normalized three-arm process."""

from collections import Counter, deque
from itertools import product


def normalize(rows):
    rows = sorted(rows)
    low, c = rows[0]
    return tuple((g-low, b-3**(g-low)*c) for g, b in rows)


def children(rows):
    for digit in (0, 1):
        result = []
        for g, b in rows:
            z = 3**g * digit + b
            e = z % 2
            result.append((g + e, (3**e * z + e) // 2))
        yield normalize(result)


def test(condition):
    if not condition:
        raise ArithmeticError("triple check failed")


def search(state, limit):
    """Minimum steps to distinct grades of range ≥4, avoiding fusion."""
    frontier = deque([(state, 0)])
    seen = {state}
    while frontier:
        rows, depth = frontier.popleft()
        if 0 < rows[1][0] < rows[2][0] and rows[2][0] >= 4:
            return depth
        if depth < limit:
            for nxt in children(rows):
                if len(set(nxt)) == 3 and nxt not in seen:
                    seen.add(nxt)
                    frontier.append((nxt, depth + 1))
    raise ArithmeticError(state)


def small_charts():
    states = set()
    for span in range(5):
        for mid, b, c in product(range(span+1), range(-16, 17), range(-16, 17)):
            state = normalize(((0, 0), (mid, b), (span, c)))
            if len(set(state)) == 3:
                states.add(state)
    immediate = ((0, 0), (1, 1), (2, 4))
    delayed = ((0, 0), (1, 2), (2, 8))
    test(all(len(set(s)) < 3 for s in children(immediate)))
    test(list(children(delayed)) == [immediate, delayed])
    states.remove(immediate)
    states.remove(delayed)
    return sorted(Counter(search(s, 16) for s in states).items())


def raw_runs(n):
    """Check the survival residue by direct shortcut iteration."""
    survivors = []
    for x in range(1 << n):
        arms = [(0, x), (1, 3*x+2), (2, 9*x+8)]
        for _ in range(n+1):
            arms = [(g + y % 2, (3**(y % 2) * y + y % 2) // 2)
                    for g, y in arms]
            if len(set(arms)) < 3:
                break
        else:
            survivors.append(x)
    test(survivors == [(1 << n) - 1])
    return 1 << n


if __name__ == "__main__":
    distribution = small_charts()
    print("distinct nonexceptional triples", sum(v for _, v in distribution))
    print("minimum steps", distribution)
    print("survival residues", sum(raw_runs(n) for n in range(16)))
