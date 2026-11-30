"""Replay the signed sparse edit identity on actual positive shortcut paths."""

from itertools import product


def paths(seed, length):
    result = [seed]
    for _ in range(length):
        n = result[-1]
        result.append((3 * n + 1) // 2 if n % 2 else n // 2)
    return result


def alignments(n, m):
    if n == 0 and m == 0:
        yield ()
        return
    for di, dj in ((1, 1), (1, 0), (0, 1)):
        if di <= n and dj <= m:
            for tail in alignments(n - di, m - dj):
                yield ((di, dj),) + tail


def check_pair(native, comp, columns):
    i, j = len(native) - 1, len(comp) - 1
    d0 = comp[j] - native[i]
    m = a = 0
    defects = []
    for di, dj in reversed(columns):
        u, u0 = native[i], native[i - di]
        v, v0 = comp[j], comp[j - dj]
        e = dj * (v0 % 2)
        c = 2**dj * u - e - 3**e * u0
        if 3**e * (v0 - u0) != 2**dj * (v - u) + c:
            raise ArithmeticError(("column recurrence", native, comp, columns, i, j))
        if (di, dj) == (1, 1) and u0 % 2 == v0 % 2:
            if c:
                raise ArithmeticError(("matched correction", native, comp, columns, i, j))
        else:
            defects.append((c, m + dj, a))
        m += dj
        a += e
        i -= di
        j -= dj
        correction = sum(cj * 2 ** (m - rj) * 3**tj for cj, rj, tj in defects)
        if 3**a * (comp[j] - native[i]) != 2**m * d0 + correction:
            raise ArithmeticError(("sparse prefix sum", native, comp, columns, i, j))


def main():
    count = 0
    for n, m in product(range(4), repeat=2):
        scripts = tuple(alignments(n, m))
        for x, y in product(range(1, 15), repeat=2):
            native = paths(x, n)
            comp = paths(y, m)
            for script in scripts:
                check_pair(native, comp, script)
                count += 1
    print(f"{count:,} ordinary alignments passed all prefix identities.")


if __name__ == "__main__":
    main()
