"""Mixed group bound. Reprice stored lattice inputs from PR 228 separately."""
from fractions import Fraction as F
from hashlib import sha256
from math import ceil

from slabs import END, G, U, HERE, DATA, count, plan, margin


def old(z, a, b, arc=False):
    l = ceil(z/(3*G)) + 3
    assert l == ceil(z/(3*U)) + 3

    def wind(i):
        assert int(i*l*G) == int(i*l*U)
        return int(i*l*G)

    h = wind(4)-z-2
    r = wind(1)
    d = r+1+(4*l).bit_length()
    assert h >= r+9 and d+2 < wind(2)
    bits = [(8*l+1).bit_length(), a+1, b+1,
            (1+(1 << (d+1-r))).bit_length()]
    if arc:
        # Reuse the same list charge with the arc rate 2.306 and constant 24.
        return count(4*l, 3, 14, bits) + F(21*l, 1000) + 18
    return count(4*l, 3, 12, bits)


def check_arc():
    from transfer import V, row, below, group, weight, RATE
    assert RATE[3] == 2285
    assert 5*3**9 > 24*2**12 and 12*U-19 < F(19551, 10**6)
    assert 2*G-3 > F(169924, 10**6)
    # Price the restricted TBB with the same vector as unrestricted groups.
    w = group(1, 5)
    for u, v in enumerate(V[2]):
        cost = sum(z*weight(2, t) for t, z in row(w, u))
        assert below(F(cost, 6 * 15**2 * v), 1003)
    assert F(2347) - F(665, 2)*F(169924, 10**6) + 787*F(19551, 10**6) < 2306
    assert 665 + 787*21 + 2500 + 12*(2366-2306) < 24000


def main():
    worst = []
    rows = [tuple(map(int, r.split())) for r in DATA.read_text().splitlines()]
    schedule = list(plan())
    assert len(rows) == len(schedule)
    for (a, b, _, _), (z, x, y) in zip(schedule, rows):
        assert b == z
        if b <= 8192:
            continue
        worst.append((margin(max(8192, a), b, x, y, 3, 13), b))
    assert min(worst)[0] > 0
    print("Fresh data, mixed group, minimum margin and slab end", min(worst))
    data = (HERE / "upper_lists.txt").read_text()
    assert sha256(data.encode()).hexdigest() == (
        "1ed89706a62007187e0d03a80070e5559803148b97ba651b4a054b436966c555")
    high = END
    check_arc()
    extra, arc = [], []
    for line in data.splitlines():
        z, x, y = map(int, line.split())
        assert z > high
        extra.append((F(high, 2)-16-old(z, x, y), z))
        arc.append((F(high, 2)-16-old(z, x, y, True), z))
        high = z
    assert high == 68745201 and min(extra)[0] > 0
    assert min(arc)[0] > 0
    print("Nine-step lookback, smallest margin", min(arc))
    print("Prior list inputs, count and smallest new margin", len(extra), min(extra))


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O")
    main()
