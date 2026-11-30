"""Polynomial exact maximum normalized inverse offsets at a positive odd root.

The recurrence compares actual integer binary prefixes of the preceding unit
winner with ordinary forward iterates. See POLYNOMIAL_PHYSICAL_OFFSET_OPTIMIZER.md.
"""

from dataclasses import dataclass
from fractions import Fraction
from typing import Iterator


@dataclass(frozen=True)
class Winner:
    leaf: int
    clock: int
    outward: tuple[int, ...]

    def offset(self, root: int) -> Fraction:
        return Fraction(root) - Fraction(3 ** len(self.outward) * self.leaf, 1 << self.clock)


@dataclass(frozen=True)
class Level:
    depth: int
    ordinary: Winner
    unit: Winner


def _least_parent(previous: Winner, unit_required: bool) -> Winner:
    for exponent in range(1, 5):
        numerator = (previous.leaf << exponent) - 1
        parent, remainder = divmod(numerator, 3)
        if remainder == 0 and (not unit_required or parent % 3 != 0):
            return Winner(parent, previous.clock + exponent, previous.outward + (exponent,))
    raise ArithmeticError("positive unit has no short admissible parent")


def _forward_word(leaf: int, root: int, depth: int, clock: int) -> tuple[int, ...] | None:
    """Replay a candidate from its odd leaf and enforce both exact clocks."""
    state = leaf
    elapsed = 0
    exponents = []
    for step in range(depth):
        numerator = 3 * state + 1
        exponent = (numerator & -numerator).bit_length() - 1
        elapsed += exponent
        if elapsed + depth - step - 1 > clock:
            return None
        state = numerator >> exponent
        exponents.append(exponent)
    if elapsed != clock or state != root:
        return None
    return tuple(reversed(exponents))


def _next(root: int, depth: int, previous: Winner) -> Level:
    ordinary = None
    unit = None
    # A switch has total clock s−b ≥ depth and floor(w/2^b) = 3 times an odd leaf.
    last_drop = min(previous.clock - depth, (previous.leaf // 3).bit_length() - 1)
    for drop in range(last_drop, 0, -1):
        truncated = previous.leaf >> drop
        leaf, remainder = divmod(truncated, 3)
        if remainder or leaf % 2 == 0:
            continue
        clock = previous.clock - drop
        word = _forward_word(leaf, root, depth, clock)
        if word is None:
            continue
        candidate = Winner(leaf, clock, word)
        if ordinary is None:
            ordinary = candidate
        if leaf % 3:
            unit = candidate
            break
    if ordinary is None:
        ordinary = _least_parent(previous, False)
    if unit is None:
        unit = ordinary if ordinary.leaf % 3 else _least_parent(previous, True)
    return Level(depth, ordinary, unit)


def winner_levels(root: int, depth: int) -> Iterator[Level]:
    """Yield simultaneous ordinary and unit winners at depths one through depth.

    A nonunit terminal has no positive-depth odd inverse word and yields no levels.
    """
    if not isinstance(root, int) or root <= 0 or root % 2 == 0:
        raise ValueError("a positive odd terminal is required")
    if not isinstance(depth, int) or depth < 0:
        raise ValueError("a nonnegative odd depth is required")
    if root % 3 == 0:
        return
    previous = Winner(root, 0, ())
    for step in range(1, depth + 1):
        current = _next(root, step, previous)
        yield current
        previous = current.unit


def optimal_winner(root: int, depth: int, *, unit_leaf: bool = False) -> Winner | None:
    """Return the chosen maximum, or None if the specified paths are absent."""
    levels = winner_levels(root, depth)
    last = None
    for level in levels:
        last = level
    if depth == 0:
        return Winner(root, 0, ()) if not unit_leaf or root % 3 else None
    if last is None:
        return None
    return last.unit if unit_leaf else last.ordinary
