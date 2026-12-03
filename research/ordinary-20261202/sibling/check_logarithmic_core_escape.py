"""Replay positive logarithmic-length runs and the least-core height inequalities."""

from fractions import Fraction
from math import gcd


def require(condition, message):
    if not condition:
        raise ValueError(message)


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def run(y):
    v = y + 1
    length = (v & -v).bit_length() - 1
    core = v >> length
    return length, core, 3**length * core


def raw_residue(parities):
    source, current, slope = 0, 0, 1
    for clock, parity in enumerate(parities):
        bit = (current % 2) ^ parity
        source += bit << clock
        current += bit * slope
        require(current % 2 == parity, "binary lifting")
        current = step(current)
        if parity:
            slope *= 3
    return source, 1 << len(parities)


def ideal_word(initial, k):
    value = initial
    upper = Fraction(3, 2)
    margin = min(value - 1, upper - value)
    lengths = []
    for _ in range(k):
        m = 2 if value < Fraction(4, 3) else 1
        value = value * upper**m / 2
        margin = min(margin, value - 1, upper - value)
        lengths.append(m)
    return margin, lengths


def long_control(k):
    size = 16 * (k + 1)
    best_margin, best_initial, best_word = 0, None, None
    for i in range(1, size // 2):
        initial = Fraction(size + i, size)
        margin, word = ideal_word(initial, k)
        if margin > best_margin:
            best_margin, best_initial, best_word = margin, initial, word
    require(best_margin >= Fraction(1, 32 * (k + 1)), "exact rotation control margin")
    parities = []
    for length in best_word:
        parities.extend([1] * length + [0])
    parities.append(1)
    base, modulus = raw_residue(parities)
    base += ((1 - base) * pow(modulus, -1, 3) % 3) * modulus
    modulus *= 3
    target = (k + 1)**2 * 2**(3*k + 10)
    y = base + ((target - base + modulus - 1) // modulus) * modulus
    estimate = Fraction(y + 1, 4) / best_initial
    near = estimate.numerator // estimate.denominator
    u = min((n for n in range(near - 3, near + 4) if gcd(n, 6) == 1),
            key=lambda n: abs(n - estimate))
    require(target <= y < 2 * target and y % 6 == 1, "positive launch")
    for expected in best_word:
        require(4*u - 1 <= y <= 6*u and y % 6 == 1, "interior entry")
        m, a, crest = run(y)
        require(m == expected and a >= u and a % 3 and crest % 4 == 3,
                "actual singleton and primitive upper-shadow cofactor")
        physical = y
        for _ in range(m + 1):
            physical = step(physical)
        y = (crest - 1) // 2
        require(physical == y, "ordinary clock")
    require(4*u - 1 <= y <= 6*u and y % 6 == 1, "terminal entry")
    return u.bit_length(), len(parities) - 1


def local_controls():
    checked = forced = 0
    for u in range(5, 600, 2):
        if u % 3 == 0:
            continue
        for y in range(7, 6*u + 1, 6):
            m, a, crest = run(y)
            if crest % 4 == 1:
                require((y - 1) // 2 < 3*u and (y - 1) % 6 == 0,
                        "smaller lower multiple")
                checked += 1
                continue
            nxt = (crest - 1) // 2
            require(nxt % 6 == 1, "new entry")
            if nxt <= 6*u and a >= u:
                require(m <= 2 and (m == 1 or y >= 4*u - 1), "two interior lengths")
            if nxt > 6*u:
                require((m == 2 and 8*nxt <= 54*u + 5) or (m >= 3 and a < u),
                        "crossing alternatives")
            checked += 1
        if u % 8 == 5:
            require(run(9*u)[2] % 4 == 1 and run(4*u - 1)[2] % 4 == 1,
                    "two genuine lower comparisons at valuation two")
            forced += 1
    return checked, forced


def check():
    checked, forced = local_controls()
    cases = [long_control(k) for k in (4, 8, 16, 32, 64, 128)]
    require(cases[-1][0] < 420 and cases[-1][1] > 300, "long control scale")
    for z in range(68, 2049):
        # Use u in [2^z,2^(z+1)), and round the numerator outwards.
        k = (z + 4) // 2
        r = z // 6
        require(k <= 4*r and 16 * (k + 1)**2 < 2**z, "uniform near-seam bounds")
    print(f"{checked} physical local controls, {forced} valuation-two exclusions, "
          f"six prescribed positive segments through 128 runs: {cases}")


if __name__ == "__main__":
    check()
