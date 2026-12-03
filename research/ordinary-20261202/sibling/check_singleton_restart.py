"""Replay actual positive restart paths and growing ordinary CRT witnesses."""


def shortcut(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def odd_part(x):
    return x // (x & -x)


def core(x):
    x = odd_part(x)
    while x % 3 == 0:
        x //= 3
    return x


def native_run(x):
    """Count inputs by executing the positive shortcut, up to the next odd entry."""
    assert x > 0 and x % 2 == 1
    odds = evens = 0
    while x % 2 == 1:
        x = shortcut(x)
        odds += 1
    while x % 2 == 0:
        x = shortcut(x)
        evens += 1
    return x, odds, evens


def restart(n, max_runs=500):
    x = n
    for _ in range(max_runs):
        y, _, evens = native_run(x)
        if evens >= 2:
            assert x != n
            return odd_part((x - 1) // 2), x
        x = y
    raise AssertionError("intended nonsingleton not reached")


def positive_lift(word, h):
    """Lift a raw parity word one bit at a time, then prescribe exact v3."""
    residue, endpoint, odd_count = 0, 0, 0
    for i, symbol in enumerate(word):
        bit = int(symbol)
        if endpoint % 2 != bit:
            residue += 1 << i
            endpoint += 3 ** odd_count
        endpoint = shortcut(endpoint)
        odd_count += bit
    dyadic = 1 << len(word)
    ternary = 3 ** (h + 1)
    lift = (3 ** h - residue) * pow(dyadic, -1, ternary) % ternary
    return residue + (lift + ternary) * dyadic


def check_rewinds():
    count = 0
    for h in (1, 2, 3, 5, 8):
        for m in (2, 3, 5, 8, 13):
            for r in (1, 3, 7):
                n = positive_lift("1" * m + "0" + "110" * r + "1", h)
                x = n
                previous = n
                for i in range(r):
                    y, run_length, evens = native_run(x)
                    assert evens == 1 and run_length == (m if i == 0 else 2)
                    assert native_run(y)[2] == 1
                    p = 2 * y + 1
                    assert native_run(p)[2] >= 2
                    a = p // 3 ** run_length
                    assert a % 3 != 0 and (1 << run_length) * a - 1 == x
                    assert (x if x % 3 == 0 else 2 * x + 1) == previous
                    previous, x = p, y
                count += 1
    return count


def check_restarts():
    expected = [(111, 445), (159, 319), (303, 607)]
    n = 27
    for pair in expected:
        assert restart(n) == pair
        n = pair[0]
    while n != 1:
        n = shortcut(n)

    count = 0
    for h in (1, 2, 3, 7):
        for k in (1, 2, 5, 12):
            for gain, width in ((2, 13), (8, 25)):
                block = "110" * width + "1100"
                n = positive_lift(block * k + "1", h)
                assert n % 3 ** (h + 1) == 3 ** h
                x = n
                for _ in range(k):
                    for _ in range(width):
                        x, odds, evens = native_run(x)
                        assert (odds, evens) == (2, 1)
                    terminal_x = x
                    x, odds, evens = native_run(x)
                    assert (odds, evens) == (2, 2)
                    next_n, first_nonsingleton = restart(n)
                    assert first_nonsingleton == terminal_x
                    assert next_n > gain * n and core(next_n) > gain * core(n)
                    assert next_n % 3 == 0 and next_n % 9 != 0
                    n = next_n
                count += 1
    return count


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O so that arithmetic assertions are checked.")
    print(f"{check_rewinds()} shadow chains and {check_restarts()} restart chains verified")
