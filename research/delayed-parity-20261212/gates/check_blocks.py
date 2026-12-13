"""Small integer certificates for CONSECUTIVE.md and ODD.md."""


def tick(g, x):
    return (g + 1, (3 * x + 1) // 2) if x & 1 else (g, x // 2)


def surviving(width, step, horizon):
    """Store (grade g, intercept c), representing 3**g times the unread tail + c."""
    current = {0: [(0, step * i) for i in range(width)]}
    for t in range(horizon):
        nxt = {}
        bits = (1,) if step == 2 and t == 0 else (0, 1)
        for r, arms in current.items():
            for b in bits:
                shifted = [tick(g, c + b * 3**g) for g, c in arms]
                if len(set(shifted)) == width:
                    nxt[r + (b << t)] = shifted
        current = nxt
        yield set(current)


def ordinary():
    assert list(surviving(6, 1, 4)) == [{0, 1}, set(range(4)), {5, 6, 7}, {13}]
    assert list(surviving(5, 1, 7))[-1] == {30, 61, 62, 110, 125, 126}
    for n in (30, 446, 110, 126):
        phases = []
        for start in range(n, n + 5):
            q, x, t = 0, start, 0
            while x != 1:
                q, x = tick(q, x)
                t += 1
                assert t < 500
            phases.append(2 * q - t)
        assert len(set(phases)) == 5
        print("five starts", n, phases)


def odd():
    for d in range(18, 25):
        levels = list(surviving(d, 2, 14))
        assert levels[-1] == {
            (a + (b << 13)) % (1 << 14)
            for a in range(-41, -41 + 2 * (25 - d), 2) for b in (0, 1)
        }
        if d == 24:
            assert levels[9] == {475, 983}
        print("odd starts", d, "counts", *map(len, levels))
    nine, ten = list(surviving(25, 2, 10))[-2:]
    assert nine and not ten
    print("25 odd starts, survivors through 9", sorted(nine))

    cycles = set()
    for start in (-17, -5, -1, 1):
        z = start
        while z not in cycles:
            cycles.add(z)
            z = tick(0, z)[1]
        assert z == start
    assert all(3 * x + 1 not in cycles for x in cycles)
    pilots = {x: (0, x) for x in range(-41, 6, 2)}
    for t in range(1, 11):
        pilots = {x: tick(g, y) for x, (g, y) in pilots.items()}
        assert len(set(pilots.values())) == 24
        if t == 8:
            assert [pilots[x] for x in (-29, -15, -11)] == [(2, -1), (3, -1), (4, -1)]
    assert all(y in cycles for g, y in pilots.values())


if __name__ == "__main__":
    ordinary()
    odd()
