"""Exact lower and upper bounds for the ternary union in Limit.md."""

from fractions import Fraction


R, D, H = 11, 12, 23
POWER = [3**d for d in range(D + 1)]
INV = [[pow(2**j, -1, p) for j in range(H + 1)] for p in POWER]


def require(condition):
    if not condition:
        raise ValueError("invalid density calculation")


def markers():
    """All distinct signed data with E < R."""
    data = []
    for m in range(1, 1 << (R - 1), 2):
        x, steps, odds = m, 0, 0
        seen = set()
        while x not in (1, 7) and x not in seen:
            require(steps < 200)
            seen.add(x)
            steps += 1
            odds += x % 2
            x = (3 * x - 1) // 2 if x % 2 else x // 2
        if x == 1 and steps - odds < R:
            data.append((steps - odds, m))
        if x == 7:
            grade = 3 * odds - 2 * steps
            for e in range(R):
                if grade + 2 * e >= 7:
                    data.append((e, m))
    require(len(data) == len(set(data)) == 189)
    require(all(m <= 2**e for e, m in data))
    return data


def small_union(data):
    """Mark every full cylinder that crosses by depth D."""
    marked = bytearray(POWER[D])
    ceiling = POWER[D].bit_length() - 1

    def extend(j, c, d):
        # The inverse expression at this node is (2**j * N - c) / 3**d.
        if 2**j < POWER[d]:
            r = (c * INV[d][j]) % POWER[d]
            marked[r::POWER[d]] = bytes([1]) * POWER[D - d]
            return
        if d == D:
            return
        # Even all subsequent gaps equal to one must allow a strict crossing.
        last = ceiling - j - (D - d - 1)
        for h in range(1, last + 1):
            extend(j + h, (c << h) + POWER[d], d + 1)

    for e, m in data:
        extend(e, m, 0)
    return compress(marked)


def compress(marked):
    """Record every shorter cylinder contained in the marked set."""
    covered = [None] * D + [marked]
    for d in reversed(range(D)):
        a = covered[d + 1]
        k = POWER[d]
        covered[d] = bytearray(a[i] & a[i + k] & a[i + 2 * k] for i in range(k))
    return covered


def residual(data, covered, unit=4**H, terminal=None):
    """Charge uncaptured subtrees in units of 1/unit."""
    require(unit % 4**H == 0)

    def walk(j, c, d):
        r = (c * INV[d][j]) % POWER[d]
        if covered[d][r]:
            return 0
        require(2**j >= POWER[d])
        if d == D:
            if terminal is not None:
                return terminal(j, d)
            return POWER[d] * (unit // 4**j)
        total = POWER[d] * (unit // 4**H)  # Sum over all h > H-j.
        for h in range(1, H - j + 1):
            total += walk(j + h, (c << h) + POWER[d], d + 1)
        return total

    return sum(walk(e, m, 0) for e, m in data)


def main():
    data = markers()
    covered = small_union(data)
    require(sum(covered[D]) == 255611)
    remainder = residual(data, covered)
    small = Fraction(sum(covered[D]), POWER[D])
    upper = small + Fraction(remainder, 4**H) + Fraction(1, 2**R)
    print(f"{len(data)} signed data, known union {small}, residual numerator {remainder}")
    print(f"Survival interval [{1 - upper}, {1 - small}]")
    require(Fraction(1001, 2000) < 1 - upper <= 1 - small < Fraction(13, 25))


if __name__ == "__main__":
    main()
