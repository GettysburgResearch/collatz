"""Full-cube replay for the two live ANDs in FRONTIER.md. Python 3.10+."""
from itertools import product
from critical import walk
from wire import and_rows, fast, predecessor


def affine(table, h):
    """Check that the entire table is additive modulo the current precision."""
    n = len(next(iter(table)))
    x = table[(0,)*n]
    coeff = [table[tuple(int(i == j) for j in range(n))] - x for i in range(n)]
    for key, val in table.items():
        assert (val-x-sum(d*b for d, b in zip(coeff, key))) % (1 << h) == 0
    return coeff


def reader(w):
    table = {}
    for key in product(range(2), repeat=w):
        rows = [(7, 3, 74+2*b, 17) for b in key]
        x, h = predecessor(rows, 0, 0)
        table[key] = x
        for b in key:
            assert x % 128 == 74 + 2*b
            x, count = walk(x, 7)
            assert count == 3
    d = affine(table, h)
    assert all((u & -u) == 2 << (7*i) for i, u in enumerate(d))
    return table, h


def prepend(table, h, j):
    """Keys consist of j earlier live bits, this output, then fresh literals."""
    coeff = affine(table, h)
    delta = coeff[j] % (1 << h)
    row = fast().row(delta, h)
    k, s, r, _ = row
    result = {}
    for key, suffix in table.items():
        if key[j]:
            continue
        for x, y in product(range(2), repeat=2):
            bits = key[:j] + (x, y) + key[j+1:]
            shape = and_rows(x, y)
            z, n = predecessor(shape + [row], suffix, h)
            result[bits] = z
            # No computed output was needed to encode z. Use x*y only to check.
            mid, count = walk(z, 59*len(shape))
            assert count == 34*len(shape)
            assert mid % (1 << k) == (r+x*y) % (1 << k)
            end, count = walk(mid, k)
            assert count == s
            assert end % (1 << h) == table[key[:j]+(x*y,)+key[j+1:]]
    new = affine(result, n)
    for i in range(j):
        assert (new[i] & -new[i]) == (coeff[i] & -coeff[i]) << (n-h)
    return result, n


def main():
    w = 2
    table, h = reader(w)
    for j in reversed(range(w)):
        table, h = prepend(table, h, j)
    # Reading actual positives with no interventions at the gate boundaries.
    traces = set()
    for (a, b, c, d), residue in table.items():
        x, _ = walk((1 << h)+residue, h-7*w)
        trace = []
        for answer in (a*b, c*d):
            assert x % 128 == 74+2*answer
            trace.append((x % 128-74)//2)
            x, count = walk(x, 7)
            assert count == 3
        traces.add(tuple(trace))
    assert len(traces) == 4
    print(f"{len(table)} complete runs, all {len(traces)} traces, {h} steps, {h+1} seed bits.")


if __name__ == "__main__":
    assert __debug__, "Run without -O"
    main()
