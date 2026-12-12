"""Check the one-fibre reconstruction of SOLENOID.md §5 in finite examples.

Only the Python standard library is needed. The solver receives the parity
table of the deeper *unmarked* fibre, and computes just the short prefix.
Polynomials over F_2 are bitsets, least significant coefficient first.
"""

import argparse


def numerators(k):
    values = [0]
    for j in range(k):
        values += [3 * c + (1 << j) for c in values]
    return values


def row_labels(k):
    return [pow(3, i, 1 << k) for i in range(1 << (k - 2))]


def unmarked_parity(depth):
    count = bytearray(1 << depth)
    for c in numerators(depth):
        count[c % len(count)] ^= 1
    return count


def recover(n, k, parity):
    """Recover the grade arrays at depths 0 to n."""
    assert 1 <= n and 4 <= k and n + 1 <= (1 << (k - 2)) - k + 2
    m, d = 1 << n, 1 << k
    mask = (1 << m) - 1

    def mul(a, b):
        if a.bit_count() < b.bit_count():
            a, b = b, a
        product = 0
        while b:
            product ^= a << ((b & -b).bit_length() - 1)
            b &= b - 1
        return (product & mask) ^ (product >> m)

    def inv(a):
        assert a.bit_count() & 1
        # Frobenius gives a^(2^n) = a(1) = 1.
        acc = 1
        for _ in range(n):
            acc = mul(mul(acc, acc), a)
        assert mul(acc, a) == 1
        return acc

    rows = {b: [0] * (n + 2) for b in row_labels(k)}
    for c in numerators(k):
        for p in range(n + 1):
            carry, b = divmod(c, d)
            if b in rows:
                rows[b][p] ^= 1 << (carry % m)
            c *= 3
    for b, row in rows.items():
        row[-1] = sum(parity[b + d * c] << c for c in range(m))

    matrix = list(rows.values())
    for p in range(n + 1):
        i = next(i for i in range(p, len(matrix)) if matrix[i][p].bit_count() & 1)
        matrix[p], matrix[i] = matrix[i], matrix[p]
        unit = inv(matrix[p][p])
        matrix[p] = [mul(unit, x) for x in matrix[p]]
        for i, row in enumerate(matrix):
            if i != p and row[p]:
                matrix[i] = [x ^ mul(row[p], y) for x, y in zip(row, matrix[p])]
    assert all(not any(row) for row in matrix[n + 1:])

    top = [-1] * m
    for p, row in enumerate(matrix[:n + 1]):
        assert row[:-1] == [int(p == q) for q in range(n + 1)]
        shift = -pow(3, -p, m)
        for c in range(m):
            if (row[-1] >> c) & 1:
                t = shift * c % m
                assert top[t] == -1
                top[t] = p
    assert min(top) == 0
    result = [top]
    for j in reversed(range(n)):
        half = 1 << j
        top = result[-1]
        assert all(abs(top[t] - top[t + half]) == 1 for t in range(half))
        result.append([min(top[t], top[t + half]) for t in range(half)])
    return list(reversed(result))


def check(n):
    k = 4
    while (1 << (k - 2)) - k + 2 < n + 1:
        k += 1
    parity = unmarked_parity(n + k)
    result = recover(n, k, parity)
    for t in range(1 << n):
        x = t
        q = 0
        for j in range(n + 1):
            assert result[j][t % (1 << j)] == q
            if x % 2:
                q += 1
                x = 3 * x + 1
            x //= 2
    print(f"n={n:2}, k={k}, depth={n + k:2}, odd counts={sum(parity):6}, all grades OK")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-n", type=int, default=10)
    for size in range(1, parser.parse_args().max_n + 1):
        check(size)
