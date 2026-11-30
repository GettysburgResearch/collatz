"""All-date exact ordinary cover decision by candidate seeds and parity jumps."""

from __future__ import annotations

from dataclasses import dataclass


def step(z: int) -> int:
    return (3*z + 1)//2 if z & 1 else z//2


class NativePrefix:
    """Physical states, prefix grades, and the powers needed for match jumps."""

    def __init__(self, seed: int, length: int):
        if seed < 1 or length < 0:
            raise ValueError('positive source and nonnegative length required')
        self.length = length
        self.states = [seed]
        self.grades = [0]
        self.threes = [1]
        for _ in range(length):
            z = self.states[-1]
            bit = z & 1
            self.states.append(step(z))
            self.grades.append(self.grades[-1] + bit)
            if bit:
                self.threes.append(3*self.threes[-1])

    def jump(self, i: int, other: int, length: int) -> int:
        """Advance two arms across a known matching physical block."""
        grade = self.grades[i+length] - self.grades[i]
        return self.states[i+length] + self.threes[grade]*((other-self.states[i]) >> length)

    def match_length(self, i: int, other: int) -> int:
        difference = abs(other-self.states[i])
        if difference == 0:
            return self.length-i
        valuation = (difference & -difference).bit_length()-1
        return min(self.length-i, valuation)


@dataclass(frozen=True)
class Decision:
    distance: int
    comparator_source: int
    comparator_length: int


def fixed_seed(native: NativePrefix, y: int, b: int, budget: int) -> Decision | None:
    """Minimum within budget over every comparison length from the specified y."""
    if y < 1 or b < 1 or budget < 0:
        raise ValueError('positive seeds and nonnegative budget required')
    n = native.length
    cache_start = max(0, n-budget-1)
    tail = None

    def extend(i: int, z: int, diagonal: int) -> tuple[int, int]:
        nonlocal tail
        matching = native.match_length(i, z)
        j = i + diagonal
        if tail is None and j <= cache_start <= j+matching:
            start_value = native.jump(i, z, cache_start-j)
            tail = [start_value]
            for _ in range(n+budget-cache_start):
                tail.append(step(tail[-1]))
        return i+matching, native.jump(i, z, matching)

    front = {0: extend(0, y, 0)}
    if front[0] == (n, b):
        return Decision(0, y, n)
    # The diagonal is j-i, with i native letters and j comparator letters.
    # Locations with equal edit count are scored before any new layer starts.
    for e in range(1, budget+1):
        following = {}
        for diagonal in range(-e, e+1):
            best_i = -1
            best_z = None
            # Previous budget, then substitution, native deletion, insertion.
            for di, dj in ((0, 0), (1, 1), (1, 0), (0, 1)):
                source_diagonal = diagonal+di-dj
                previous = front.get(source_diagonal)
                if previous is None:
                    continue
                old_i, old_z = previous
                i = min(old_i, n-di)
                j = i+source_diagonal
                if i < 0 or j < 0 or i+di <= best_i:
                    continue
                if old_i != i:
                    if tail is None or j < cache_start:
                        raise RuntimeError('missing bounded terminal cache')
                    old_z = tail[j-cache_start]
                best_i = i+di
                best_z = step(old_z) if dj else old_z
            if best_z is None:
                continue
            reached = extend(best_i, best_z, diagonal)
            following[diagonal] = reached
            if reached == (n, b):
                return Decision(e, y, n+diagonal)
        front = following
    return None


def cycle_reject(native: NativePrefix, b: int, budget: int) -> bool:
    """Rational matched-run exclusion on a detected disjoint positive cycle."""
    seen = {}
    for i, z in enumerate(native.states):
        if z not in seen:
            seen[z] = i
            continue
        start = seen[z]
        period = i-start
        cycle = native.states[start:i]
        if b in cycle:
            return False
        minimum_height = min(cycle)
        # ceil(log2 Y), initially at the later endpoints of the comparison.
        height_log = (max(b, max(cycle))-1).bit_length()
        divisor = 3*minimum_height
        available = budget+start
        consumed = available
        for _ in range(available+1):
            scaled = height_log+(height_log+divisor-1)//divisor
            consumed += period+scaled
            if consumed >= native.length-start:
                return False
            height_log = period+1+scaled
        return True
    return False


def minimum(native: NativePrefix, b: int, budget: int) -> Decision | None:
    """Exact unrestricted minimum up to budget. Runtime depends on the proven seed cap."""
    if b < 1 or budget < 0:
        raise ValueError('positive target and nonnegative budget required')
    n = native.length
    g = native.threes[-1]
    delta = b-native.states[-1]
    if delta % g == 0:
        seed = native.states[0]+((delta//g) << n)
        if seed < 1:
            raise RuntimeError('unexpected nonpositive exact inverse')
        return Decision(0, seed, n)
    budget = min(budget, n)
    if budget == 0:
        return None
    # A standard cycle phase mismatch resolves by one more native tick.
    if step(native.states[-1]) == b:
        return Decision(1, native.states[0], n+1)
    if n > 0 and native.states[-2] == b:
        return Decision(1, native.states[0], n-1)
    if cycle_reject(native, b, budget):
        return None
    cap = (b*(3**budget) << n)//g
    best = None
    for y in range(1, cap+1):
        current_budget = budget if best is None else best.distance-1
        # Only sources within the improved incumbent budget can beat it.
        if y > (b*(3**current_budget) << n)//g:
            break
        candidate = fixed_seed(native, y, b, current_budget)
        if candidate is not None:
            best = candidate
            if best.distance == 1:  # exact distance zero was excluded above
                break
    return best
