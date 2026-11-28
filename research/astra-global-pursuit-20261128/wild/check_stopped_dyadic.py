"""Exact controls for the stopped dyadic prefix calculation."""

from fractions import Fraction
from itertools import product


def require(condition, message):
    if not condition:
        raise ValueError(message)


def representative(seed, residue, step):
    return residue + (1 + (seed - residue) // step) * step


def grade_horizon(source, gaps, limit):
    step = 0
    value = source
    for _ in range(gaps):
        value = 3 * value + 1
        while value % 2 == 0:
            value //= 2
            step += 1
            if step + 1 >= limit:
                return limit
    return step + 1


def check_finite_stop(seed, epsilon, gaps, limit):
    terminal = Fraction(0)
    drift = Fraction(0)
    for residue in range(1, 2**limit, 2):
        source = representative(seed, residue, 2**limit)
        stop = grade_horizon(source, gaps, limit)
        value = representative(seed, residue, 2**stop)
        terminal += 2 ** (stop - 1) / (value - seed + epsilon)
        for depth in range(1, stop):
            value = representative(seed, residue, 2**depth)
            drift += 2 ** (depth - 1) / (value - seed + 2**depth + epsilon)
    initial = 1 / (representative(seed, 1, 2) - seed + epsilon)
    require(terminal - drift == 2 ** (limit - 1) * initial, "stopped drift")


def apply_word(value, word):
    for gap in word:
        value = (3 * value + 1) / 2**gap
    return value


def check_affine_word(seed, ternary_seed, word):
    total_grade = sum(word)
    modulus = 3 ** len(word)
    odd_step = 2 ** (total_grade + 1)
    intercept = apply_word(Fraction(0), word)
    const = int(intercept * 2**total_grade)
    source_class = ((2**total_grade - const) * pow(modulus, -1, odd_step)) % odd_step
    source = representative(seed, source_class, odd_step)
    endpoint = apply_word(Fraction(source), word)
    real = apply_word(seed, word)
    ternary = apply_word(Fraction(ternary_seed), word)
    tclass = ternary.numerator * pow(ternary.denominator, -1, modulus) % modulus
    oclass = tclass if tclass % 2 else tclass + modulus
    nearest = representative(real, oclass, 2 * modulus)
    require(endpoint == nearest, "wrong nearest representative")
    epsilon = Fraction(7, 3)
    slope = Fraction(modulus, 2**total_grade)
    require(
        modulus / (nearest - real + epsilon * slope)
        == 2**total_grade / (source - seed + epsilon),
        "affine pullback",
    )


def main():
    drift_controls = 0
    word_controls = 0
    for seed in [Fraction(0), Fraction(5), Fraction(35, 2), Fraction(83, 7)]:
        for epsilon in [Fraction(1), Fraction(7, 3), Fraction(11)]:
            for gaps in [1, 2, 3]:
                check_finite_stop(seed, epsilon, gaps, 9)
                drift_controls += 1
        for ternary_seed in [0, 4, -11]:
            for length in range(1, 5):
                for word in product(range(1, 5), repeat=length):
                    check_affine_word(seed, ternary_seed, word)
                    word_controls += 1
    print(f"{drift_controls} exact stopped identities, {word_controls} exact word identities")


if __name__ == "__main__":
    main()
