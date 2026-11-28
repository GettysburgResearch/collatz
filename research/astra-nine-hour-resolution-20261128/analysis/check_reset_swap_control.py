"""Replay the RESET_SWAP_SELECTOR proper-subsystem control and policy checks."""

import argparse
import importlib.util
import random
from pathlib import Path


def load_checker(directory):
    spec = importlib.util.spec_from_file_location("control_exact_checker",
                                                 directory / "check_vector_polynomial.py")
    checker = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(checker)
    return checker


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("patched_directory", type=Path)
    args = parser.parse_args()
    checker = load_checker(args.patched_directory)
    monomials = [[0, 0], [1, 0], [0, 1], [2, 0], [1, 1], [0, 2]]
    control = {"policy": "reset-even-swap-odd", "initial_score": [0, 0],
               "monomials": monomials, "strict_boundary": "even",
               "omitted_boundary": "odd", "polynomials": {}}
    for symbol in "abefg":
        offset = 1 if symbol in "ab" else 2
        control["polynomials"][symbol] = [
            [[offset, 1, 0, 0, 0, 0] for _ in range(2)] for _ in range(3)]
    verified = checker.check(control, allow_control=True)
    assert verified["scope"] == "proper-system control only"
    del control["omitted_boundary"]
    try:
        checker.check(control)
    except ValueError as error:
        assert "odd failure" in str(error)
    else:
        raise AssertionError("the missing odd rule must fail in the full system")

    # Each difference of two degree-four bivariate polynomials is determined
    # by its values on {0,...,4}^2. Compare with direct nested evaluations.
    rng = random.Random(20261128)
    for _ in range(40):
        polys = [{tuple(m): rng.randrange(4) for m in monomials} for _ in range(3)]
        outer, inner = polys[0], polys[1:]
        expansion = checker.compose(outer, inner)
        assert all(sum(m) <= 4 for m in expansion)
        for x in range(5):
            for y in range(5):
                value = lambda p, u, v: sum(c * u**i * v**j for (i, j), c in p.items())
                expected = value(outer, *(value(p, x, y) for p in inner))
                assert value(expansion, x, y) == expected
    print("Proper reset-swap control accepted; full odd comparison rejected.")
    print("40 quartic compositions independently determined on a 5 by 5 grid.")


if __name__ == "__main__":
    main()
