"""Exact affine checks for Forward.md, valid also under python -O."""


def require(condition):
    if not condition:
        raise ValueError("affine check failed")


def advance(pair, steps):
    a, b = pair
    for _ in range(steps):
        require(a % 2 == 0)
        if b % 2:
            a, b = 3 * a, 3 * b + 1
        a, b = a // 2, b // 2
    return a, b


ROWS = [
    (4, 1, 0, 2, 0, 3, 1),
    (16, 3, 0, 4, 0, 9, 2),
    (16, 15, 1, 3, 2, 12, 11),
    (32, 11, 0, 5, 0, 27, 10),
    (32, 23, 0, 5, 0, 27, 20),
    (64, 27, 2, 4, 1, 54, 23),
    (64, 39, 1, 5, 1, 54, 33),
    (128, 59, 0, 7, 0, 81, 38),
    (128, 7, 0, 7, 0, 81, 5),
    (256, 123, 0, 8, 0, 243, 118),
    (256, 251, 2, 6, 0, 243, 239),
    (256, 71, 1, 7, 0, 243, 68),
    (256, 199, 0, 8, 0, 243, 190),
]


def main():
    sites, covered = set(), []
    for a, b, t, j, i, c, d in ROWS:
        require(a == 2 ** (t + j) and a > c > 0 and 0 < b < a)
        require(0 < d < b or b == d == 1)
        covered.extend(range(b, 256, a))
        p, q = advance((a, b), t)
        if t:
            if t == 1:
                require(b % 16 == 15 or (b % 16 == 7 and q % 8 == 3))
                sites.add((p, q))
            else:
                require(t == 2 and b % 32 == 27 and q % 4 == 2)
                sites.add(advance((p, q), 1))
            p, q = 3 * p, 3 * q
        require(advance((p, q), j) == advance((c, d), i))
    require(sorted(covered) == list(range(1, 256, 2)))
    require(sites == {(24, 23), (96, 59), (384, 107), (72, 31), (288, 283)})
    print("PASS: 13 affine rows, 128 odd residues, 5 tripling classes")


if __name__ == "__main__":
    main()
