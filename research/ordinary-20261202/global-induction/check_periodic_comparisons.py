"""Check exact offsets for powered parity factors and ordinary endpoint controls."""

from fractions import Fraction
from itertools import product


def require(condition, message):
    if not condition:
        raise ValueError(message)


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def offset(word):
    numerator = 0
    for tick, odd in enumerate(word):
        if odd:
            numerator = 3 * numerator + 2**tick
    return numerator


def check_factors(factors):
    terms = []
    elapsed = odd_count = 0
    raw = []
    for word, copies in factors:
        length = len(word)
        odds = sum(word)
        new_length = copies * length
        new_odds = copies * odds
        terms = [(c, k, h + new_odds) for c, k, h in terms]
        c = Fraction(offset(word), 3**odds - 2**length)
        terms.extend(((c, elapsed, new_odds), (-c, elapsed + new_length, 0)))
        elapsed += new_length
        odd_count += new_odds
        raw.extend(word * copies)
    require(all(0 <= h <= odd_count for _, _, h in terms), "odd-exponent range")
    total = sum(c * 2**k * 3**h for c, k, h in terms)
    require(total == offset(raw), "powered-word sparse offset")
    return raw


def physical_source(word):
    # Fix the unique required parity prefix and then choose a positive lift.
    residue = 0
    current = 0
    grade = 1
    for tick, wanted in enumerate(word):
        if current % 2 != wanted:
            residue += 2**tick
            current += grade
        if wanted:
            grade *= 3
        current = step(current)
    start = residue + 2**len(word)
    value = start
    for wanted in word:
        require(value % 2 == wanted, "positive realization of parity word")
        value = step(value)
    return start, value


def main():
    dictionary = [(0,), (1,), (1, 0), (1, 1, 0), (0, 1, 0, 1)]
    checks = unequal = 0
    for left, right in product(dictionary, repeat=2):
        for first, second in product((0, 1, 3, 11), repeat=2):
            word = check_factors(((left, first), (right, second)))
            start, final = physical_source(word)
            require(final * 2**len(word) == 3**sum(word) * start + offset(word),
                    "physical endpoint disagrees with expansion")
            checks += 1
            unequal += left != right and first > 1 and second > 1

    for copies in range(2, 121):
        source = 2**(3 * copies) - 5
        value = source
        for wanted in (1, 1, 0) * copies:
            require(value % 2 == wanted, "ordinary height-padded negative-cycle control")
            value = step(value)
        require(value == 9**copies - 5, "wrong shifted ternary power")

    normalization_checks = 0
    for coefficient, pilot in [(Fraction(1), Fraction(-1)), (Fraction(1), Fraction(-5)),
                               (Fraction(1), Fraction(0)), (Fraction(5), Fraction(1)),
                               (Fraction(1, 3), Fraction(-1, 3))]:
        for u in range(25):
            for v in range(5):
                x = coefficient * 2**u * 3**v + pilot
                if x <= 0 or x.denominator != 1:
                    continue
                ordinary = int(x)
                signed = pilot
                count = 0
                for _ in range(u):
                    odd = signed.numerator % 2
                    require(ordinary % 2 == odd, "signed prefix disagrees with positive path")
                    count += odd
                    signed = (3*signed + 1) / 2 if odd else signed / 2
                    ordinary = step(ordinary)
                require(ordinary == coefficient * 3**(v + count) + signed,
                        "two-prime normalized endpoint")
                normalization_checks += 1

    require(checks == 400 and unequal == 80, "powered-word test count")
    print(f"{checks} powered-word expansions with positive lifts, "
          f"{unequal} distinct-word controls with both repeat counts above one, "
          f"119 growing ordinary 110 controls, {normalization_checks} normalized positive sources")


if __name__ == "__main__":
    main()
