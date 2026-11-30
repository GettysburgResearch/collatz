"""Exact all-clock normalized-offset optimization at a fixed odd depth.

The first-gap and total-clock cutoffs are proved in EXACT_NORMALIZED_OFFSET_OPTIMIZER.md.
It is not a guessed truncation of the positive inverse tree.
"""

from fractions import Fraction
from functools import lru_cache


def require(condition, message):
    if not condition:
        raise ValueError(message)


def odd_step(x):
    require(x > 0 and x % 2 == 1, "positive odd source required")
    numerator = 3 * x + 1
    e = (numerator & -numerator).bit_length() - 1
    return numerator >> e, e


@lru_cache(maxsize=None)
def _optimal(q, residue):
    if q == 0:
        return Fraction(0), ()
    if residue % 3 == 0:
        return None
    modulus = 3 ** (q - 1)
    best = None
    for e in range(1, min(q + 4, 3 * q - 1) + 1):
        numerator = (1 << e) * residue - 1
        if numerator % 3:
            continue
        parent = (numerator // 3) % modulus
        suffix = _optimal(q - 1, parent)
        if suffix is None:
            continue
        score = (1 + 3 * suffix[0]) / (1 << e)
        word = (e,) + suffix[1]
        if best is None or score > best[0]:
            best = score, word
        elif score == best[0]:
            require(word == best[1], "distinct normalized maximizers")
    require(best is not None, "unit inverse path was lost")
    require(sum(best[1]) <= min(4 * q - 2, 3 * q + 2), "proved linear total-clock cap failed")
    return best


def optimal_offset(z, q):
    """Return (exact maximum beta, outward exponent word) at odd root z."""
    require(isinstance(z, int) and z > 0 and z % 2 == 1,
            "positive odd root required")
    require(isinstance(q, int) and q >= 0, "nonnegative depth required")
    return _optimal(q, z % (3**q))


def inverse_word(z, word):
    state, total, beta = z, 0, Fraction(0)
    for i, e in enumerate(word):
        numerator = (1 << e) * state - 1
        require(numerator % 3 == 0, "nonintegral inverse word")
        parent = numerator // 3
        require(parent > 0 and parent % 2 == 1, "invalid odd parent")
        require(odd_step(parent) == (state, e), "wrong inverse valuation")
        state = parent
        total += e
        beta += Fraction(3**i, 1 << total)
    require(Fraction(state * 3 ** len(word), 1 << total) == z - beta,
            "incorrect inverse affine identity")
    return state, total, beta


def counted_path(x, length):
    require(x > 0, "positive source required")
    grade = 0
    for _ in range(length):
        if x % 2:
            x = (3 * x + 1) // 2
            grade += 1
        else:
            x //= 2
    return x, grade


def descent_witness(x, q):
    """Return a fully checked smaller counted sibling, or None at this depth.

    None only means that the supplied native prefix maximizes beta.
    It is not a nonconvergence certificate.
    """
    require(x > 0 and x % 2 == 1 and q >= 1, "odd source and positive depth required")
    z, native_total = x, 0
    for _ in range(q):
        z, e = odd_step(z)
        native_total += e
    native_beta = z - Fraction(3**q * x, 1 << native_total)
    best = optimal_offset(z, q)
    require(best is not None and best[0] >= native_beta, "native word missing")
    if best[0] == native_beta:
        return None
    outer, inverse_total, beta = inverse_word(z, best[1])
    length = max(native_total, inverse_total)
    lift = length - native_total
    upper = (1 << lift) * x
    lower = (1 << (length - inverse_total)) * outer
    require(0 < lower < upper, "no strict physical descent")
    require(counted_path(upper, length) == (z, q), "native counted path failed")
    require(counted_path(lower, length) == (z, q), "comparison counted path failed")
    return {
        "source": x, "odd_depth": q, "dyadic_lift": lift,
        "upper": upper, "lower": lower, "raw_clock": length,
        "terminal": z, "outward_exponents": list(best[1]),
        "native_beta": str(native_beta), "better_beta": str(beta),
    }
