"""Exact bounded ordinary inverse-tree edit search via sparse modular sums.

A type string fixes comparator total length and grade. Every candidate cut has
one precomputable residue for its edit rank. Two halves meet on a residue and
one ordinary cursor inequality. Arithmetic uses Python integers throughout.
"""

from __future__ import annotations

from dataclasses import dataclass
from itertools import product
from typing import Iterator


@dataclass(frozen=True)
class Edit:
    name: str
    source: int | None
    output: int | None

    @property
    def consumes(self) -> int:
        return int(self.source is not None)

    @property
    def emits(self) -> int:
        return int(self.output is not None)

    @property
    def grade_shift(self) -> int:
        return (self.output or 0) - (self.source or 0)

    @property
    def length_shift(self) -> int:
        return self.emits - self.consumes


EDITS = (Edit('D0', 0, None), Edit('D1', 1, None),
         Edit('I0', None, 0), Edit('I1', None, 1),
         Edit('S01', 0, 1), Edit('S10', 1, 0))


def apply_step(value: int) -> int:
    return (3 * value + 1) // 2 if value % 2 else value // 2


def native_path(seed: int, length: int) -> tuple[int, ...]:
    if seed < 1 or length < 0:
        raise ValueError('positive source and nonnegative length required')
    states = [seed]
    for _ in range(length):
        states.append(apply_step(states[-1]))
    return tuple(states)


@dataclass(frozen=True)
class Witness:
    edits: tuple[tuple[int, str], ...]
    comparator_source: int
    comparator_word: tuple[int, ...]
    target: int


@dataclass(frozen=True)
class Candidate:
    cut: int
    after: int
    residue: int


def half_routes(tables: list[list[Candidate]], modulus: int,
                index: int = 0, cursor: int = 0, amount: int = 0,
                cuts: tuple[int, ...] = ()) -> Iterator[tuple[int, int, tuple[int, ...]]]:
    if index == len(tables):
        yield amount, cursor, cuts
        return
    for option in tables[index]:
        if option.cut >= cursor:
            yield from half_routes(tables, modulus, index + 1, option.after,
                                   (amount + option.residue) % modulus,
                                   cuts + (option.cut,))


def residue_tables(states: tuple[int, ...], grades: list[int], types: tuple[Edit, ...],
                   output_length: int, output_grade: int, modulus: int) -> list[list[Candidate]]:
    n = len(states) - 1
    powers_two = [1 % modulus]
    powers_three = [1 % modulus]
    for _ in range(output_length):
        powers_two.append((2 * powers_two[-1]) % modulus)
    for _ in range(output_grade):
        powers_three.append((3 * powers_three[-1]) % modulus)

    delta_length = delta_grade = 0
    tables = []
    for edit in types:
        candidates = []
        for i in range(n + 1 - edit.consumes):
            if edit.source is not None and edit.source != states[i] % 2:
                continue
            p = i + delta_length
            remaining_grade = output_grade - grades[i] - delta_grade - (edit.output or 0)
            if not (0 <= p <= output_length - edit.emits and 0 <= remaining_grade <= output_grade):
                continue
            after = i + edit.consumes
            defect = (2 ** edit.emits * states[after]
                      - 3 ** (edit.output or 0) * states[i] - (edit.output or 0))
            weight = powers_two[p] * powers_three[remaining_grade] * defect % modulus
            candidates.append(Candidate(i, after, weight))
        tables.append(candidates)
        delta_length += edit.length_shift
        delta_grade += edit.grade_shift
    return tables


def recover(states: tuple[int, ...], target: int, types: tuple[Edit, ...],
            cuts: tuple[int, ...]) -> Witness:
    source_bits = tuple(value % 2 for value in states[:-1])
    output = []
    cursor = 0
    for cut, edit in zip(cuts, types):
        output.extend(source_bits[cursor:cut])
        if edit.output is not None:
            output.append(edit.output)
        cursor = cut + edit.consumes
    output.extend(source_bits[cursor:])
    y = target
    for bit in reversed(output):
        numerator = 2 * y - bit
        divisor = 3 ** bit
        if numerator % divisor:
            raise RuntimeError('syndrome solution failed inverse divisibility')
        y = numerator // divisor
    if y < 1:
        raise RuntimeError('nonpositive computed source')
    replay = native_path(y, len(output))
    if replay[-1] != target or tuple(v % 2 for v in replay[:-1]) != tuple(output):
        raise RuntimeError('failed independent forward replay')
    return Witness(tuple((cut, edit.name) for cut, edit in zip(cuts, types)),
                   y, tuple(output), target)


def search_native(seed: int, length: int, budget: int, target: int = 1) -> Witness | None:
    """Return minimum positive witness within budget, or None after exact exclusion."""
    if budget < 0 or target < 1:
        raise ValueError('nonnegative budget and positive target required')
    states = native_path(seed, length)
    grades = [0]
    for value in states[:-1]:
        grades.append(grades[-1] + value % 2)
    for t in range(min(budget, length) + 1):  # The empty word always costs length.
        for types in product(EDITS, repeat=t):
            m = length + sum(edit.length_shift for edit in types)
            k = grades[-1] + sum(edit.grade_shift for edit in types)
            if not (0 <= k <= m):
                continue
            modulus = 3 ** k
            target_sum = pow(2, m, modulus) * (states[-1] - target) % modulus
            tables = residue_tables(states, grades, types, m, k, modulus)
            if any(not table for table in tables):
                continue
            cut_at = t // 2
            left_best = {}
            for amount, cursor, cuts in half_routes(tables[:cut_at], modulus):
                if amount not in left_best or cursor < left_best[amount][0]:
                    left_best[amount] = (cursor, cuts)
            for amount, _, cuts in half_routes(tables[cut_at:], modulus):
                partner = left_best.get((target_sum - amount) % modulus)
                if partner is not None and (not cuts or partner[0] <= cuts[0]):
                    return recover(states, target, types, partner[1] + cuts)
    return None
