"""Replay signed witnesses for K_j, and check each entire cylinder by its affine slope."""

from collections import Counter
from fractions import Fraction
from functools import lru_cache

CYCLES = {-1: (1, 1), -5: (3, 2), -17: (11, 7)}
CONTROL_POWERS = {-1: 0, -5: 2, -17: 5}


def require(value, message):
    if not value:
        raise ArithmeticError(message)


def walk(value, steps):
    odds = 0
    for _ in range(steps):
        parity = value % 2
        odds += parity
        value = (3 * value + 1) // 2 if parity else value // 2
    return value, odds


@lru_cache(maxsize=None)
def entrance(value):
    odds = 0
    for clock in range(100_000):
        if value in CYCLES:
            return value, clock, odds
        value, increment = walk(value, 1)
        odds += increment
    raise ArithmeticError("unresolved signed orbit in finite census")


def signed_witness(j, k, trits=0):
    target, t, p = entrance(1 - 2 * 3**j)
    cycle, r, q = entrance(-3**k)
    if target != cycle:
        return None
    period, odds = CYCLES[cycle]
    # Extra right laps are allowed. Negative signed winding adds them to the left.
    winding = (j + p - k - q + trits) // odds
    left = t + max(0, -winding) * period
    right = r + max(0, winding) * period
    grade = j + p - k - q - winding * odds
    scale = Fraction(2)**(1 + right - left) * Fraction(3)**grade
    depth = max(1, left - 1)
    require(grade >= -trits, "integrality of the power of three")
    return depth, scale, k, left, right


def check_lift(j, witness, trits=0):
    depth, scale, k, left, right = witness
    require(walk(1 - 2 * 3**j, left)[0] == walk(-3**k, right)[0], "signed targets")
    for multiple in (1, 3):
        w = (2**depth) * (3**trits) * multiple - 1
        d = scale * (w + 1) - 1
        require(d.denominator == 1 and d > 0, "positive ordinary input")
        site = walk(2 * 3**j * w + 1, left)[0]
        require(site == walk(3**k * int(d), right)[0], "physical common site")


def main():
    for c, (period, odds) in CYCLES.items():
        require(walk(c, period) == (c, odds), "cycle period and odd count")
        require(Fraction(2**period, 3**odds) <= Fraction(15, 16), "cycle expansion")
    bank = range(25)
    depths, unresolved, basins = [], [], Counter()
    for j in range(1, 257):
        basin, _, _ = entrance(1 - 2 * 3**j)
        basins[basin] += 1
        rows = [row for k in bank if (row := signed_witness(j, k)) is not None]
        paid = [row for row in rows if row[2] == 0 or row[1] <= 1]
        if paid:
            witness = min(paid)
            check_lift(j, witness)
            depths.append(witness[0])
        else:
            unresolved.append(j)
    require(unresolved == [1, 2], "enumerated uncovered exponents")
    require(basins == {-1: 71, -5: 137, -17: 48}, "signed census")
    require(max(depths) == 2050, "largest certificate shell")
    for j, k, trits, expected in ((1, 2, 7, Fraction(2048, 2187)),
                                  (2, 5, 12, Fraction(524288, 531441)),
                                  (7, 5, 0, Fraction(243, 256))):
        witness = signed_witness(j, k, trits)
        require(witness[1] == expected, "concrete winding scale")
        check_lift(j, witness, trits)
    require(Fraction(15, 16)**33 < Fraction(1, 8), "constant in the uniform proof")
    for c, k in CONTROL_POWERS.items():
        target, r, q = entrance(-3**k)
        require(target == c and k + q <= 7 and (2**r) * abs(c) <= 3**(k+q),
                "uniform control prefactors")
    unsupported, physical_depths = [], []
    for j in range(1, 512):
        c, t, p = entrance(1 - 2 * 3**j)
        period, odds = CYCLES[c]
        wind = (j + p) // odds
        scale = Fraction(2)**(1 + wind * period - t) * 3**(j + p - wind * odds)
        if scale > 1 or (scale == 1 and c == -1):
            unsupported.append(j)
            continue
        h = max(1, t - 1)
        w = 3 * (2**h) - 1
        y = scale * (w + 1) + c
        require(y.denominator == 1 and 0 < y < w, "smaller physical input")
        require(walk(int(y), wind * period)[0] == walk(2 * 3**j * w + 1, t)[0],
                "genuine merger with smaller input")
        if j >= 74:
            physical_depths.append(h)
    require(len(unsupported) == 40 and max(unsupported) == 73 and max(physical_depths) == 4261,
            "optimal small-exponent numerical census")
    require(102 * Fraction(15, 16)**72 < 1, "all j >= 512 numerical contraction")
    for c in CYCLES:
        for n in range(1, 3 * abs(c) // 2 + 1):
            target, r, q = entrance(-n)
            if target == c:
                require(2**r >= 3**q, "short incoming simple segments")
    print("ordinary smaller competitor at every j=74..511; maximum h=4261; all j>=512 analytic")
    print("254 whole-cylinder exclusions among j=1..256; only 1,2 remain; largest h=2050")
    print("verified exact j=1,2,7 winding scales and the constants for every j>=256")


if __name__ == '__main__':
    main()
