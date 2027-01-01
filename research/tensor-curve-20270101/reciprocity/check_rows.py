"""Finite checks for Rows.md. Uses only the standard library."""
from collections import Counter, defaultdict
from itertools import combinations, combinations_with_replacement, product
from math import prod

from check_columns import minor, tableau_counts


def local_expansion(indices, q, m):
    """Replace source row q by target row q minus the sum of all others."""
    yield indices, 1
    if q in indices:
        for j in range(m):
            if j not in indices:
                new = tuple(j if i == q else i for i in indices)
                inversions = sum(x > y for x, y in combinations(new, 2))
                yield tuple(sorted(new)), -(-1)**inversions


def degrees(sets, m):
    counts = Counter(i for rows in sets for i in rows)
    return tuple(counts[i] for i in range(m))


def local_tests(m, r, degree, q):
    target = [tuple((i + 2)**j if i != q else 2*j + 1 for j in range(r))
              for i in range(m)]
    source = target.copy()
    source[q] = tuple(2 * target[q][j] - sum(row[j] for row in target)
                      for j in range(r))
    sets = list(combinations(range(m), r))
    values = {rows: minor(rows, target) for rows in sets}
    reachable = defaultdict(set)
    trials = 0
    for choices in combinations_with_replacement(sets, degree):
        initial = degrees(choices, m)
        total = 0
        for terms in product(*(local_expansion(I, q, m) for I in choices)):
            final = degrees([I for I, _ in terms], m)
            change = initial[q] - final[q]
            assert change >= 0
            assert sum(abs(x - y) for x, y in zip(initial, final)) == 2 * change
            reachable[initial].add(final)
            total += prod(sign * values[I] for I, sign in terms)
        assert total == prod(minor(I, source) for I in choices)
        trials += 1
    assert set(reachable) == set(tableau_counts(m, r, degree))
    return reachable, trials


def run():
    m, r, degree = 4, 2, 2
    heights = (2, 5)
    # None handles a block with no row change.
    pivots = ((0, 3), (1, None))
    costs = ((-4, 0, -2, -3), (0, -5, -1, -2), (4, 5, 3, 5))
    counts = tableau_counts(m, r, degree)
    unchanged = {b: {b} for b in counts}
    changes = {None: unchanged}
    trials = 0
    for i in range(m):
        changes[i], number = local_tests(m, r, degree, i)
        trials += number

    def cost(b, vector):
        return sum(M * sum(c * (x - 1) for c, x in zip(vector, block))
                   for M, block in zip(heights, b))

    def replaced(b, rows):
        return sum(M * (block[q] - 1)
                   for M, block, q in zip(heights, b, rows) if q is not None)

    def multiplicity(b):
        return prod(counts[block] for block in b)

    checked = lost = 0
    for u in (1, 3, 6):
        for place, rows in enumerate(pivots):
            bad_targets = defaultdict(set)
            for b in product(counts, repeat=2):
                z = [cost(b, vector) for vector in costs]
                if max(abs(replaced(b, p)) for p in pivots) > u or sum(z) > u:
                    continue
                pair = tuple(x // u * u for x in z[:2])
                assert z[2] <= u - sum(pair)
                options = [changes[q][block] for q, block in zip(rows, b)]
                for target in product(*options):
                    q = replaced(target, rows)
                    delta = replaced(b, rows) - q
                    assert delta >= 0
                    for w, vector in enumerate(costs):
                        assert abs(cost(target, vector) - z[w]) <= 10 * delta
                    checked += 1
                    if q < -u:
                        bad_targets[target].add(pair)
                    else:
                        assert cost(target, costs[place]) <= pair[place] + 21 * u
            total = 0
            for target, pairs in bad_targets.items():
                q = abs(replaced(target, rows))
                assert len(pairs) * u**2 <= (22*u + 20*q)**2
                total += len(pairs) * multiplicity(target)
            second = sum(multiplicity(b) * replaced(b, rows)**2
                         for b in product(counts, repeat=2))
            assert total * u**2 <= 42**2 * second
            lost += total
    assert lost > 0
    print(f"{trials} minor products, {checked} weight transfers, "
          f"{lost} summed target dimensions")


if __name__ == "__main__":
    run()
