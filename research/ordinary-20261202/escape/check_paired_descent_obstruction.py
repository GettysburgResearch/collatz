"""Replay the binary steering, exact ordinary lifts, and integer lower bound."""


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def walk(x, n):
    p = 0
    for _ in range(n):
        p += x % 2
        x = step(x)
    return x, p


def require(ok, label):
    if not ok:
        raise ArithmeticError(label)


def steer(q, k):
    q_end, q_odds = walk(q, k)
    t_end, t_odds = walk(3 * q, k)
    rows = [(q_end, q_odds), (t_end, t_odds + 1)]
    def lower_parity(odd):
        nonlocal q, k, rows
        i = min(range(2), key=lambda j: rows[j][1])
        bit = (rows[i][0] % 2) ^ odd
        q += bit << k
        rows = [(step(a + bit * 3**g), g + (a + bit) % 2) for a, g in rows]
        k += 1

    while True:
        (a, g), (b, h) = sorted(rows, key=lambda row: row[1])
        c = b - 3 ** (h - g) * a
        if h == g:
            return q, k, rows
        if not c:
            lower_parity(1)
        elif c % 2 == 0:
            lower_parity(0)
        elif h - g == 1 and c == 1:
            for parity in (0, 0, 1, 1):
                lower_parity(parity)
        else:
            lower_parity(1)


def main():
    eligible = verified = 0
    for k in range(1, 9):
        for q in range(1, 2**k, 2):
            x, p = walk(q, k)
            y, r = walk(3 * q, k)
            if (x, p) == (y, r + 1):
                continue
            eligible += 1
            prefix, clocks, rows = steer(q, k)
            (small, g), (large, h) = sorted(rows)
            require(g == h and small < large and large % 3, "nonzero unit tie")
            stride = 3**g
            power = 1
            first = 0
            while power % stride != large % stride:
                power *= 2
                first += 1
            period = 2 * 3 ** (g - 1)
            first += max(0, (clocks + 3 - first + period - 1) // period) * period
            # Independently replay the explicit lifted rank whenever moderate.
            if first > 1800:
                continue
            q_lift = prefix + (2**first - large) // stride * 2**clocks
            require(q_lift > 0 and q_lift % 2**k == q, "actual rank in original class")
            a, _ = walk(q_lift, clocks)
            b, _ = walk(3 * q_lift, clocks)
            require({a, b} == {2**first, 2**first - (large - small)}, "two ordinary endpoints")
            signed, p = walk(small - large, first)
            positive, _ = walk(min(a, b), first)
            require(positive == 3**p + signed and 0 < positive < 3**p, "signed lift")
            require((large - small) * 3**p >= 2**first, "integer growth certificate")
            verified += 1
    print("eligible dyadic classes steered", eligible, "explicit endpoint lifts", verified)


if __name__ == "__main__":
    main()
