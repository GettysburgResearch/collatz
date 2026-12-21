"""Exact-integer smoke tests for RECORDS.md. Python 3.10+, standard library.

The reference implementation stores large integers and is not the logspace
machine. W and A in the small examples are deliberately below the theorem's
conservative scales so that both success and failure occur.
"""
from random import Random


def T(y):
    return (3*y + 1)//2 if y % 2 else y//2


def reference(x, steps, floor, cap):
    """Return trajectory via stored (time, odd count, correction) or None."""
    out = []
    s = d = 0
    for j in range(steps+1):
        y = (x * 3**s >> j) + d
        out.append(y)
        if j == steps or y <= floor:
            return out
        s += y % 2
        d = T(y) - (x * 3**s >> (j+1))
        if not 0 <= d <= cap:
            return None


def check_toy(x, w=8, A=2):
    """Compare a scaled analogue of the record test with actual trajectories."""
    length = x.bit_length()
    floor = 1 << (w+2)
    N = 25*length
    assert length > w+2 and N <= 1 << (w+1)
    y = x
    values = [y]
    # 3^s_j is the numerator for lambda_j with denominator 2^j.
    numer = least_num = 1
    least_t = 0
    high_records_ok = True
    drawup_ok = True
    visited = False
    for j in range(N+1):
        if numer << least_t <= least_num << j:
            least_num, least_t = numer, j
            assert 0 <= y - (x*numer >> j) <= j
            if numer << (length-1) >= 1 << (w+j):
                u = 1
                z = y
                for h in range(1, w+1):
                    if z % 2:
                        u *= 3
                    z = T(z)
                    if u > A << h:
                        high_records_ok = False
                # u / 2^w <= 2^(-w/24).
                if u**24 > 1 << (23*w):
                    high_records_ok = False
            else:
                assert y <= floor
        if numer << least_t > (A*least_num) << j:
            drawup_ok = False
        if y <= floor:
            visited = True
            break
        if j < N:
            if y % 2:
                numer *= 3
            y = T(y)
            values.append(y)
    replay = reference(x, N, floor, N*A)
    if high_records_ok:
        assert drawup_ok and visited
    if drawup_ok:
        assert replay is not None
    if replay is not None:
        assert replay == values
    return int(high_records_ok), int(drawup_ok), int(replay is not None)


def check():
    assert 3**72 < 2**115
    stats = [check_toy(x) for x in range(1 << 11, 1 << 14)]
    totals = tuple(map(sum, zip(*stats)))
    assert 0 < totals[0] <= totals[1] <= totals[2] < len(stats)
    print("Toy", len(stats), "good records / small drawup / replay", totals)
    rng = Random(20261220)
    cases = 0
    for L in (32, 64, 128, 256):
        for _ in range(30):
            x = rng.randrange(1 << (L-1), 1 << L)
            seq = reference(x, 5*L, 0, (1 << (5*L)))
            assert seq[0] == x and len(seq) == 5*L+1
            assert all(T(a) == b for a, b in zip(seq, seq[1:]))
            cases += 1
    print("Exact replays through 5L steps", cases)
    for k in (16, 32, 64, 128):
        x = (1 << k)-1
        assert reference(x, k, 0, 5) is None
    print("Small-cap rejections on rising words", 4)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    check()
