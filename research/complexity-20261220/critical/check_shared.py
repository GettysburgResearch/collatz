"""Small exact replay for the two-instruction-list collision in SHARED.md."""
from itertools import product
from check_dip import I, checks, inv, schedule, step


def program(bits, words):
    x0, x1, y0, y1 = bits
    instructions = ()
    for x, y in ((x0, y0), (x1, y1)):
        g, f = ("12034" if x else I), ("23014" if y else I)
        instructions += (g, f, inv(g), inv(f))
    return tuple(schedule(sum((words[g] for g in instructions), ())))


def launch(rows):
    # Force the last anchor to be even. Use residue zero on the 3-side.
    low, k = 0, 1
    for length, count, start, end, _ in reversed(rows):
        high = (low-end)*pow(3, -count, 1 << k) % (1 << k)
        low = (high << length)+start
        k += length
    modulus = 3 << k
    return low*3*pow(3, -1, 1 << k) % modulus, modulus


def run():
    words = checks()
    v = {}
    for bits in product(range(2), repeat=4):
        if sum(bits) <= 1:
            z, modulus = launch(program(bits, words))
            v[bits] = z
    zero = (0,)*4
    changes = [v[tuple(int(j == i) for i in range(4))]-v[zero] for j in range(4)]
    buckets = {}
    pairs = []
    J, B = 3, 3
    for bits in product(range(2), repeat=4):
        rows = program(bits, words)
        k = sum(row[0] for row in rows)
        assert 3 << (k+1) == modulus
        z = (v[zero]+sum(b*c for b, c in zip(bits, changes))) % modulus
        assert z > 0 and z % 3 == 0
        x0, x1, y0, y1 = bits
        ip = x0*y0 ^ x1*y1
        state = z
        for _ in range(k):
            state = step(state)
        assert state % 2 == ip
        key = z % (3**J), B*z//modulus
        if (key, 1-ip) in buckets:
            other, alt = buckets[key, 1-ip]
            assert z != alt and (z-alt) % 3**J == 0 and abs(z-alt)*B < modulus
            pairs.append((other, bits))
        buckets[key, ip] = bits, z
    assert pairs
    print("Shared trit test:", k, "steps,", 3**J, "modulus,", B, "bins,", pairs[0])


if __name__ == "__main__":
    assert __debug__
    run()
