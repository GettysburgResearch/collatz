"""Cross-check the ordinary-source recurrence against independent residue DP."""

from fractions import Fraction
from functools import lru_cache
from pathlib import Path
import sys

from physical_offset_winner import optimal_winner, winner_levels

COORDINATOR = Path(__file__).resolve().parents[1] / "coordinator"
sys.path.insert(0, str(COORDINATOR))
from normalized_offset import inverse_word, optimal_offset


def check(condition, detail):
    if not condition:
        raise ArithmeticError(detail)


@lru_cache(maxsize=None)
def unit_residue_optimum(residue, depth):
    if residue % 3 == 0:
        return None
    if depth == 0:
        return Fraction(0), ()
    lower_modulus = 3**depth
    best = None
    # The first gap > depth+4 cannot beat the first-term 1/16
    # already available on an actual complete legal unit path.
    for exponent in range(1, depth + 5):
        parent, remainder = divmod((residue << exponent) - 1, 3)
        if remainder:
            continue
        tail = unit_residue_optimum(parent % lower_modulus, depth - 1)
        if tail is None:
            continue
        value = (1 + 3 * tail[0]) / (1 << exponent)
        if best is None or value > best[0]:
            best = value, (exponent,) + tail[1]
    return best


def test_finite_classes(limit):
    ordinary_tests = unit_tests = unit_switches = split = 0
    for depth in range(1, limit + 1):
        modulus = 3 ** (depth + 1)
        for residue in range(1, modulus):
            if residue % 3 == 0:
                continue
            root = residue if residue % 2 else residue + modulus
            last = tuple(winner_levels(root, depth))[-1]
            independent = (
                optimal_offset(root, depth),
                unit_residue_optimum(residue, depth),
            )
            for idx, win in enumerate((last.ordinary, last.unit)):
                leaf, clock, reward = inverse_word(root, win.outward)
                check((leaf, clock, reward) == (win.leaf, win.clock, win.offset(root)),
                      (root, depth, idx, "physical replay"))
                check(independent[idx] == (reward, win.outward),
                      (root, depth, idx, "independent winner comparison"))
            ordinary_tests += 1
            unit_tests += 1
            split += last.unit != last.ordinary
            if depth > 1:
                prior = optimal_winner(root, depth - 1, unit_leaf=True)
                if last.unit.clock < prior.clock:
                    unit_switches += 1
    return ordinary_tests, unit_tests, unit_switches, split


def test_long_and_edge():
    depth = 100
    root = (3 ** (depth + 1) << 400) - 1
    for only_unit in (False, True):
        high = optimal_winner(root, depth, unit_leaf=only_unit)
        check(high.outward == (1,) * depth, "global all-one ceiling")
        check(optimal_winner(1, depth, unit_leaf=only_unit).outward == (2,) * depth,
              "standard protected source")
    check(optimal_winner(3, 0).leaf == 3, "zero-depth ordinary nonunit")
    check(optimal_winner(3, 0, unit_leaf=True) is None, "zero-depth unit nonunit")
    check(optimal_winner(3, 1) is None, "nonunit root")
    for root, depth in ((0, 1), (2, 1), (5, -1), (0, 0)):
        try:
            optimal_winner(root, depth)
        except ValueError:
            pass
        else:
            raise ArithmeticError("invalid input was accepted")


if __name__ == "__main__":
    ordinary, unit, switches, split = test_finite_classes(7)
    test_long_and_edge()
    print(f"{ordinary} ordinary and {unit} unit winners match independent exact residue recursions")
    print(f"{switches} unit clock drops and {split} distinct ordinary/unit output pairs in that sweep")
    print("100-step planted positive unit roots and nonunit/zero-depth edge cases pass")
