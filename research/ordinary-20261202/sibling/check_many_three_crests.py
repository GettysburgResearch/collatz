"""Check the signed carry with one exceptional binary column and the clean reset."""

from functools import cache
from itertools import product
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "cycles"))
import check_isolated_ones as isolated


GRID = 8192
FULL = (1 << GRID) - 1
SHIFT = GRID * isolated.ALPHA // isolated.Q


def phase_interval(lower, upper):
    # Closed grid cells meeting the enlarged interval; an extra cell at each end
    # is harmless. Endpoints use the same billionth units as the published chart.
    left = max(0, GRID * lower // isolated.Q - 1)
    right = min(GRID, GRID * upper // isolated.Q + 2)
    return ((1 << (right - left)) - 1) << left


TAGS = {1: phase_interval(0, isolated.TAG_ONE_END), 2: FULL,
        4: phase_interval(isolated.TAG_FOUR_START, isolated.Q)}
WINDING = {1: phase_interval(0, isolated.Q - isolated.ALPHA + 10),
           2: phase_interval(isolated.Q - isolated.ALPHA - 10, isolated.Q)}


def rotate(bits, offset):
    return ((bits << offset) & FULL) | (bits >> (GRID - offset))


def advance_phase(bits):
    return rotate(bits, SHIFT) | rotate(bits, SHIFT + 1)


def canonical(states):
    # The first column is distinguished. Exchange the two negative columns.
    return states[:2] + tuple(sorted(states[2:]))


def signed(values):
    return values[0] + values[1] - values[2] - values[3]


@cache
def tag_mask(states):
    mask = FULL
    for state in states:
        mask &= TAGS[state // 3]
    return mask


@cache
def one_column(state, winding, distinguished):
    tag, run = divmod(state, 3)
    choices = []
    for valuation in (1, 2):
        if valuation == 1 and (tag == 1 or run == 2 or (run == 1 and not distinguished)):
            continue
        next_tag, remainder = divmod(tag << valuation, 1 << winding)
        if remainder or next_tag not in TAGS:
            continue
        next_run = run + 1 if valuation == 1 else 0
        digit = tag // 2 if valuation == 1 else 0
        modulus = tag if valuation == 1 else 2 * tag
        choices.append((3 * next_tag + next_run, digit, modulus))
    return tuple(choices)


@cache
def successors(states, value, winding, one_distinguished):
    choices = [one_column(state, winding, index == 0 and one_distinguished)
               for index, state in enumerate(states)]
    result = set()
    for actual in product(*choices):
        next_states, digits, moduli = zip(*actual)
        difference = signed(digits)
        if (value - difference) % min(moduli):
            continue
        next_value, remainder = divmod(3 * value + difference, 1 << winding)
        if not remainder:
            result.add((canonical(next_states), next_value))
    return tuple(result)


def initial(values):
    # An actual initial run of two can be treated as one at the first step:
    # it has the same ternary residue, and the allowed continuations enlarge.
    states = [3 * tag + previous_one for tag in TAGS for previous_one in (0, 1)]
    layer = {}
    for arms in product(states, repeat=4):
        residue = signed([(x // 3) * (x % 3) for x in arms])
        ordered = canonical(arms)
        mask = tag_mask(ordered)
        if mask:
            for value in values:
                if (value - residue) % 3 == 0:
                    layer[(ordered, value)] = mask
    return layer


def advance(layer, one_distinguished, accept, seen):
    after = {}
    for (states, value), phases in layer.items():
        for winding in (1, 2):
            before = phases & WINDING[winding]
            if not before:
                continue
            next_phases = advance_phase(before)
            for node in successors(states, value, winding, one_distinguished):
                if not accept(node[1]):
                    continue
                new = next_phases & tag_mask(node[0]) & ~seen.get(node, 0)
                if new:
                    after[node] = after.get(node, 0) | new
    return after


def unrestricted_cluster():
    seen = initial((0,))
    frontier = seen.copy()
    rounds = 0
    while frontier:
        # No magnitude cutoff is imposed in this search.
        frontier = advance(frontier, True, lambda _: True, seen)
        rounds += 1
        for node, phases in frontier.items():
            seen[node] = seen.get(node, 0) | phases
    maximum = max(abs(value) for _, value in seen)
    isolated.require(maximum <= 8, "a one-column cluster left the proven band")
    return rounds, maximum, sum(mask.bit_count() for mask in seen.values())


def clean_reset():
    # Sign exchange gives the negative case. An opposite nonzero sign cannot
    # occur on the next step since every digit difference has magnitude <=4.
    frontier = initial(range(1, 9))
    duration = 0
    while frontier:
        frontier = advance(frontier, False, lambda value: 0 < value <= 8, {})
        duration += 1
        isolated.require(duration <= 80, "a clean nonzero trace persisted")
    return duration


if __name__ == "__main__":
    isolated.constants()
    isolated.require(GRID * (isolated.ALPHA - 2) // isolated.Q == SHIFT ==
                     GRID * (isolated.ALPHA + 2) // isolated.Q,
                     "the true rotation must have the tested grid increment")
    print("one-column saturation rounds, maximum magnitude, cell-state pairs",
          *unrestricted_cluster())
    print("all-clean reset duration", clean_reset())
    print("clean two-sided zero-arc calendars", isolated.forced_arc(90, 8))
