"""Exact finite matched-grade repairs when the total is in its standard cycle."""

from itertools import combinations


def check(test, reason):
    if not test:
        raise AssertionError(reason)


def carries(t, k):
    return {sum(3 ** (k-i-1) * 2 ** x for i, x in enumerate(dates)): dates
            for dates in combinations(range(t), k)}


def pair_table(t, k):
    values = carries(t, k)
    return {a + b: (values[a], values[b]) for a in values for b in values}


def main():
    sums = pair_table(10, 5)
    for target in (1, 2):
        depth = {target: 0}
        for s in range(1, 66):
            new = {m: s for m in range(1, 66) if m not in depth and
                   any(1024 * z - 243 * m in sums for z in depth)}
            depth.update(new)
            if not new:
                break
        check(len(depth) == 65, "some bounded sums do not reach the required phase")
        print(f"target {target}: {len(depth)} starts, maximum ten-tick blocks {max(depth.values())}")
    for m, z, t, k in [(2, 2, 2, 1), (2, 1, 1, 0), (1, 2, 11, 6)]:
        words = pair_table(t, k)[2 ** t*z - 3 ** k*m]
        print(f"padding {m} to {z}, t={t}, g={k}: {words}")


if __name__ == "__main__":
    main()
