"""Exact finite replays of the uniform ternary reset and two gain choices."""


def require(ok, label):
    if not ok:
        raise ArithmeticError(label)


def v2(n):
    return (abs(n) & -abs(n)).bit_length() - 1


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def run(n, clocks):
    g = 0
    for _ in range(clocks):
        g += n % 2
        n = step(n)
    return n, g


def inverse_reset(r, d):
    x = r
    gaps = []
    for left in range(d, 0, -1):
        for e in range(1, 5 if left > 1 else 3):
            n = (x << e) - 1
            if n % 3 == 0 and (left == 1 or n % 9 != 0):
                gaps.append(e)
                x = n // 3
                break
        else:
            raise ArithmeticError("no bounded legal gap")
    return x, sum(gaps)


def gains(x0, k):
    """Preserve the two arm labels while choosing a fresh parity at each date."""
    rows = [run(x0, k), run(3 * x0 - 1, k)]
    rows[1] = (rows[1][0], rows[1][1] + 1)
    prefix = x0
    clocks = k

    def choose(arm, parity):
        nonlocal prefix, rows, clocks
        bit = (rows[arm][0] - parity) % 2
        prefix += bit << clocks
        rows = [(step(a + bit * 3**g), g + (a + bit) % 2) for a, g in rows]
        clocks += 1

    if rows[0] == rows[1]:
        return None
    while rows[0][1] != rows[1][1]:
        lo = int(rows[1][1] < rows[0][1])
        hi = 1 - lo
        z, b = rows[lo]
        y, g = rows[hi]
        h = g - b
        delta = y - 3**h * z
        v = v2(3**h - 1)
        t = v if delta == 0 else min(v, v2(delta))
        first_parity = (1 - delta // (1 << v)) % 2 if t == v else 0
        for j in range(t):
            require((rows[lo][0] - rows[hi][0]) % 2 == 0, "correct first mixed date")
            choose(lo, first_parity if j == 0 else 0)
        require((rows[lo][0] - rows[hi][0]) % 2 == 1, "mixed exit")
        if h == 1 and rows[hi][0] - 3 * rows[lo][0] == 1:
            for p in (0, 0, 1, 1):
                choose(lo, p)
        else:
            choose(lo, 1)
    require(rows[0][0] != rows[1][0], "steered to nonzero tie")
    while (rows[0][0] - rows[1][0]) % 2 == 0:
        choose(0, 0)
    tied = rows.copy(), prefix, clocks
    results = []
    for branch in (0, 1):
        rows, prefix, clocks = tied[0].copy(), tied[1], tied[2]
        choose(branch, 1)
        a, b = run(prefix, clocks), run(3 * prefix - 1, clocks)
        require(b[1] + 1 - a[1] == 2 * branch - 1, "physical effective gain")
        require(a[0] == rows[0][0] and b[0] == rows[1][0], "physical states")
        results.append(clocks)
    return max(results)


def main():
    resets = steered = used = large = 0
    for d in range(1, 8):
        md = 3**d
        for r in range(1, md):
            if r % 3 == 0:
                continue
            w, t = inverse_reset(r, d)
            require(t <= 4*d - 2, "linear ternary budget")
            for j in (0, 1, 7):
                endpoint, p = run(w + (j << t), t)
                require(endpoint == r + j * md and p == d, "entire reset progression")
            resets += 1
    for k in range(12):
        for x in range(2**k):
            length = gains(x, k)
            if length is None:
                continue
            steered += 1
            used = max(used, length)
            large = max(large, length / (k + 1))
    print("unit residues reset", resets, "binary classes with both gain signs", steered)
    print("maximum observed total steering clocks", used, "maximum per input bit", large)


if __name__ == "__main__":
    main()
