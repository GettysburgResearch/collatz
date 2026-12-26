"""Finite replay for Adjacent.md. No external modules required."""

from itertools import product
from random import Random


def trace(x, n):
    out = []
    for _ in range(n):
        out.append(x % 2)
        x = (3 * x + 1) // 2 if x % 2 else x // 2
    return tuple(out), x


def launch(word):
    # Invert all actual parity steps with an arbitrary zero tail.
    m = 1 << len(word)
    inv = pow(3, -1, m)
    y = 0
    for b in reversed(word):
        y = ((2 * y - 1) * inv if b else 2 * y) % m
    return y


def swap(word):
    out = list(word)
    for j in range(4, len(word), 9):
        out[j], out[j + 1] = out[j + 1], out[j]
    return tuple(out)


def psi(word, width):
    u = (1,) * (3 * width - 6) + (0,) * (6 * width + 3)
    return (launch(word) + launch(u + word) - launch(u + swap(word))) % (1 << len(word))


def inverse(y, width):
    n = 9 * width * (width + 1) // 2
    bits = [0] * n
    for i in range(n):
        bits[i] = (y ^ psi(tuple(bits), width)) >> i & 1
    return tuple(bits)


def rule(a, b, c):
    return 110 >> (4 * a + 2 * b + c) & 1


def certificate():
    lines = ("011001000", "001011000", "110000010", "000011001", "011100000", "100101000")
    for a, b, c in product(range(2), repeat=3):
        s, nxt = b * (1 + a), c * (1 + b)
        p = (0, -2, -3)
        x = (358, 304)[c] + p[s]
        w, y = trace(x, 9)
        assert w == tuple(map(int, lines[3 * c + s]))
        assert sum(w) == 3 and y == 19 + p[nxt]
        assert launch(w) == x
        assert (27 * (launch(swap(w)) - launch(w)) - 16 * (1 - rule(a, b, c))) % 512 == 0
        assert trace(138 + 54 * (1 - c) + p[s], 9)[0][-1] == c


def tape(row, n):
    m = 1 << n
    rho = 512 * pow(27, -1, m) % m
    x = 138 + 54 * (1 - row[-1])
    for b in reversed(row[:-1]):
        x = ((358, 304)[b] + rho * (x - 19)) % m
    return x


def reduction(row):
    width = len(row)
    t = width // 2
    n = 9 * (t + 1) * width
    cone = row
    for _ in range(t):
        cone = tuple(map(rule, cone, cone[1:], cone[2:]))
    stream = [0, 0] + list(row)
    for i in range(t * width):
        stream.append(rule(*stream[i:i + 3]))
    assert (stream[-1],) == cone
    true = trace(tape(stream[2:], n) + (1 << n), n)[0]
    default = tape(row + (1,) * (t * width), n)
    assert trace(default + (1 << n), n)[0][-1] == 1
    assert psi(true, width) == default
    assert true[-1] == cone[0]
    if width <= 5:
        assert inverse(default, width) == true


if __name__ == "__main__":
    certificate()
    rng = Random(262)
    count = 0
    for w in (3, 5, 7, 9):
        for initial in product(range(2), repeat=w):
            reduction(initial)
            count += 1
    for w in (11, 13, 15, 17):
        for _ in range(20):
            reduction(tuple(rng.randrange(2) for _ in range(w)))
            count += 1
    rounds = 0
    for w in (3, 5, 7):
        size = 9 * w * (w + 1) // 2
        for _ in range(12):
            word = tuple(rng.randrange(2) for _ in range(size))
            assert inverse(psi(word, w), w) == word
            target = rng.getrandbits(size)
            assert psi(inverse(target, w), w) == target
            rounds += 2
    print(f"Adjacent: table and terminal OK, {count} reductions, {rounds} random round trips")
