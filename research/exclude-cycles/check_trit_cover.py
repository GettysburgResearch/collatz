"""Finite checks for TritCover.md. All lattice coordinates scaled by D."""


def step(s, alpha, g, D):
    t, rem = divmod((s << g) - 3 * alpha, D)
    assert rem == 0
    beta = 2 if s < -D else int(s <= D)
    y = alpha + D * ((t + beta) // 3)
    e = t - 3 * ((t + beta) // 3)
    assert (s << g) == 3 * y + D * e and abs(e) <= 2
    if abs(s) <= D:
        assert abs(e) <= 1
    else:
        assert 3 * abs(y) == (abs(s) << g) - D * abs(e)
    return y, e


def verify(a, gs, D, F):
    k = len(gs)
    alphas = [a]
    for g in gs:
        m = 1 << g
        t = 3 * alphas[-1] % D
        y = ((t % D) + D * ((-t * pow(D, -1, m)) % m)) >> g
        assert 0 <= y < D and (m * y - t) % D == 0
        alphas.append(y)
    assert alphas[-1] == a

    def lap(s):
        count = 0
        for i in reversed(range(k)):
            s, e = step(s, alphas[i], gs[i], D)
            count += abs(e) <= 1
            assert abs(s) <= 4 * F**3 * D
        return s, count

    thresholds = []
    for sign in (-1, 1):
        residue = sign * a % D
        a1 = 2 * F * D + (residue or D)
        a2 = F * a1 + ((residue - F * a1) % D or D)
        assert a2 <= 4 * F**2 * D
        for start in (a1, a2):
            y, _ = lap(sign * start)
            if sign * y <= start:
                thresholds.append(sign * start)
                break
    lo, hi = thresholds
    for _ in range(8 * F**2 + 1):
        y, count = lap(lo)
        assert lo <= y <= hi and y % D == a
        if y == lo:
            assert count * (F + 2) >= 2 * k - 12 * F**3
            return count
        lo = y
    raise AssertionError("iteration exceeded lattice interval")


def main():
    assert __debug__, "use assertions"
    k, F = 9500, 4
    B = 3**k
    n = B.bit_length()
    D = (1 << n) - B
    # r_j = 2^floor(jn/k) / 3^j lies strictly between 1/2 and 2.
    assert (1 << (n - 1)) < B < (1 << n)
    assert 4 * F**3 < 3**6 and k > (21 * F**3 + 1) * 7
    gs = [(i + 1) * n // k - i * n // k for i in range(k)]
    sample = [0, 1, D // 2, D // 7, (3**(k - 1) + 1241) % D]
    print("dates with two or more choices", [verify(a, gs, D, F) for a in sample])


if __name__ == "__main__":
    main()
