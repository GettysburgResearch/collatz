"""Exact all-odd inverse-offset profile and forward continuation intervals."""
from dataclasses import dataclass
from fractions import Fraction


@dataclass(frozen=True, slots=True)
class Entry:
    score: Fraction
    parent: int
    exponent: int


def next_level(entries):
    """Return the next ternary table and half the outdegree at each old residue."""
    modulus = len(entries)
    values = [1 + 3 * entry.score if entry is not None else 0 for entry in entries]
    start = max(range(modulus), key=values.__getitem__)
    inverse_four = pow(4, -1, modulus)
    winners = [0] * modulus
    waiting = [0] * modulus
    best = [Fraction(0)] * modulus
    best[start] = values[start]
    winners[start] = start
    current = start
    for _ in range(1, modulus):
        previous = ((current - 1) * inverse_four) % modulus
        continued = best[current] / 4
        if values[previous] == continued:
            raise ArithmeticError("a positive winning tie between different words")
        if values[previous] > continued:
            best[previous] = values[previous]
            winners[previous] = previous
        else:
            best[previous] = continued
            winners[previous] = winners[current]
            waiting[previous] = waiting[current] + 1
        current = previous

    new_modulus = 3 * modulus
    children = [None] * new_modulus
    half_degrees = [0] * modulus
    inverse_two = pow(2, -1, new_modulus)
    for child, (score, winner, delay) in enumerate(zip(best, winners, waiting)):
        half_degrees[winner] += 1
        residue = 3 * child + 1
        for first in (1, 2):
            residue = (residue * inverse_two) % new_modulus
            if children[residue] is not None:
                raise ArithmeticError("duplicate child")
            children[residue] = Entry(score / (1 << first), winner, first + 2 * delay)
    return children, half_degrees


def profile(depth):
    """Build pointer tables through the requested depth."""
    if depth < 0:
        raise ValueError("depth must be nonnegative")
    levels = [[Entry(Fraction(0), 0, 0)]]
    widths = []
    for _ in range(depth):
        entries, degree = next_level(levels[-1])
        levels.append(entries)
        widths.append(degree)
    return levels, widths


def forward_word(levels, depth, residue):
    if not 0 <= depth < len(levels):
        raise ValueError("depth is outside the supplied tables")
    residue %= len(levels[depth])
    last_to_first = []
    for current_depth in range(depth, 0, -1):
        entry = levels[current_depth][residue]
        if entry is None:
            return None
        last_to_first.append(entry.exponent)
        residue = entry.parent
    return tuple(reversed(last_to_first))
