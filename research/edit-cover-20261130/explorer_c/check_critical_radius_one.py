"""Exact radius-one ordinary cover versus the native finite deadline.

Each prospective edit is located by its maximal unchanged suffix. Integral
lifting of the prefix decides a comparison against every positive start.
Small cases are independently checked by the sparse modular implementation.
"""

from __future__ import annotations

import math
import random

from sparse_syndrome import native_path, search_native


def lift(value: int, bit: int) -> int | None:
    if bit == 0:
        return 2 * value
    if value % 3 == 2:
        return (2 * value - 1) // 3
    return None


def grade_moduli(states: tuple[int, ...]) -> list[int]:
    prefix = [1]
    for state in states[:-1]:
        prefix.append(prefix[-1] * (3 if state % 2 else 1))
    return prefix


def radius_one(states: tuple[int, ...], moduli: list[int], date: int) -> bool:
    """Whether zero or one edit reaches positive target 1 at any depth."""
    suffix_value = 1
    for j in range(date, -1, -1):
        # The unaltered prefix can land at z iff z equals x_j modulo 3^grade.
        if (suffix_value - states[j]) % moduli[j] == 0:
            return True
        for emitted in (0, 1):
            before = lift(suffix_value, emitted)
            if before is not None and (before - states[j]) % moduli[j] == 0:
                return True  # Insert this letter before the suffix.
        if j == 0:
            break
        native_bit = states[j - 1] % 2
        if (suffix_value - states[j - 1]) % moduli[j - 1] == 0:
            return True  # Remove the last native letter before the suffix.
        before = lift(suffix_value, 1 - native_bit)
        if before is not None and (before - states[j - 1]) % moduli[j - 1] == 0:
            return True  # Substitute that last native letter.
        before = lift(suffix_value, native_bit)
        if before is None:
            break
        suffix_value = before
    return False


def main() -> None:
    checked = 0
    for seed in range(1, 121):
        states = native_path(seed, 31)
        moduli = grade_moduli(states)
        for n in range(32):
            exact = search_native(seed, n, 1) is not None
            if radius_one(states, moduli, n) != exact:
                raise RuntimeError((seed, n, exact))
            checked += 1
    print(f'{checked} small exact decisions matched the sparse syndrome')
    print('binary exponent   shift   samples   native by N+1   radius-one   excess')
    nu = math.log(2) - math.log(3) / 2
    rng = random.Random(20261130)
    sample_count = 1024
    for exponent in (12, 24, 48, 96, 192, 384):
        x_min = 2**exponent
        log_x = math.log(x_min)
        shifts = (-8, 0, 8)
        dates = [int(log_x / nu + a * math.sqrt(log_x)) for a in shifts]
        native_counts = [0] * len(shifts)
        edit_counts = [0] * len(shifts)
        for _ in range(sample_count):
            x = rng.randrange(x_min, 2 * x_min)
            states = native_path(x, max(dates) + 1)
            moduli = grade_moduli(states)
            first = next((i for i, z in enumerate(states) if z == 1), len(states))
            for j, n in enumerate(dates):
                native = first <= n + 1
                edit = radius_one(states, moduli, n)
                if native and not edit:
                    raise RuntimeError(('native witness lost', x, n))
                native_counts[j] += native
                edit_counts[j] += edit
        for a, count, edited in zip(shifts, native_counts, edit_counts):
            print(f'{exponent:15} {a:7} {sample_count:9} {count:15} {edited:12} {edited-count:8}')


if __name__ == '__main__':
    main()
