"""Finite exhaustive comparisons for BRANCH.md."""


def T(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def neg(x):
    return (3 * x - 1) // 2 if x % 2 else x // 2


def path(y, n):
    p = [y]
    for _ in range(n):
        p.append(T(p[-1]))
    return p


def negative_rows(L):
    # Exact reverse layers to the absorbing fixed point 1.
    vals = {1: 0}
    for _ in range(L):
        vals = {**{2 * m: k + 1 for m, k in vals.items()},
                **{(2 * m + 1) // 3: k for m, k in vals.items() if m % 3 == 1}}
    for m, k in vals.items():
        assert m <= 2 ** k
        u, steps = m, 0
        for _ in range(L):
            steps += u % 2 == 0
            u = neg(u)
        assert u == 1 and steps == k
    return vals


def check(y, n):
    p = path(y, n)
    L = next((i for i in range(n) if p[i] % 2 == 0), n)
    J = L + 2 <= n and p[L + 1] % 2 == 1
    expect = {(k + d, 3 ** (k + d) * (y + 1) - m)
              for m, k in negative_rows(L).items() for d in range(1 + J)}
    row = {p[-1]: 0}
    for i in reversed(range(n)):
        # Extend every currently suffix-dominated inverse word by one bit.
        t = p[i] % 2
        row = {**{2 * u: k + t for u, k in row.items()},
               **{(2 * u - 1) // 3: k + t - 1
                  for u, k in row.items() if u % 3 == 2 and k + t >= 1}}
    got = {(k, x) for x, k in row.items() if x < 3 ** k * (y + 1)}
    assert got == expect
    return len(got)


def transitions():
    count = 0
    for a in range(8):
        for y in (10000, 10001):
            for m in range(1, 3 ** a + 8):
                x = 3 ** a * (y + 1) - m
                b = a + x % 2 - y % 2
                if b < 0:
                    continue
                r = 3 ** b * (T(y) + 1) - T(x)
                if y % 2:
                    assert r == neg(m)
                elif m % 2:
                    assert r == (m + 3 ** a) // 2
                else:
                    assert r == (3 * m + 3 ** (a + 1) - 1) // 2
                if 2 * m > 3 ** a + 1 or (a >= 2 and 2 * m == 3 ** a + 1):
                    assert 2 * r > 3 ** b + 1
                count += 1
    return count


def collision(y, word, target):
    p, q = path(y, len(word)), path(y - 1, len(word))
    assert "".join(str(v % 2) for v in p[:-1]) == word
    assert p[-1] == q[-1] == target
    assert sum(v % 2 for v in p[:-1]) == sum(v % 2 for v in q[:-1])
    assert p[0] % 2 > q[0] % 2


if __name__ == "__main__":
    cases = [(y, n) for y in range(1, 257) for n in range(12)]
    cases.extend(((1 << n) - 1, n) for n in range(12, 19))
    print("trees", len(cases), "listed origins", sum(check(*a) for a in cases))
    print("transitions", transitions())
    collision(5, "100", 2)
    collision(3680763897, "10110110110110110101010110110101", 2988155504)
    print("equal-count collisions verified")

