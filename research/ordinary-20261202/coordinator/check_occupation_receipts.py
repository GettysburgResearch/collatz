"""Join stored lattice receipts, or independently regenerate their middle lists."""

import argparse
from fractions import Fraction
from pathlib import Path

import check_beyond_four as three


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lattices", action="store_true",
                        help="recompute every exact modular lattice list; requires python-flint and the Woods audit")
    options = parser.parse_args()
    receipt = Path(__file__).with_name("occupation_lattice_receipts.txt")
    rows = [tuple(map(int, line.split())) for line in receipt.read_text().splitlines()
            if line and not line.startswith("#")]
    low = 8192
    for high, first, second in rows:
        three.require(low < high, "ordered slab")
        q = Fraction(high, 3) / three.four.LOG_LOW
        length = three.ceil_div(q.numerator, q.denominator) + 3
        n = 4 * length
        rotation = length * three.four.LOG_LOW
        winding = rotation.numerator // rotation.denominator
        other = length * three.four.LOG_HIGH
        three.require(winding == other.numerator // other.denominator, "terminal segment winding")
        diameter_bits = winding + 1 + (2 * length).bit_length()
        lists = [0, first, second, max(0, diameter_bits - winding + 1) + 1]
        if options.lattices:
            import check_long_exact_four as lattice
            _, (recomputed_length, actual, _, _) = lattice.bounds(low, high)
            three.require((recomputed_length, actual) == (length, lists), "modular lattice mismatch")
        energy = three.ceil_div(2063 * length, 1000) + 3
        exceptional = 24 * (length // 665) + three.wide_remainder(length % 665)
        upper = ((6 * (n + 1)).bit_length() + energy + three.ceil_div(sum(lists), 4)
                 + 13 + 4 * exceptional + three.ceil_div(1264 * exceptional, 1000)
                 + three.ceil_div(15 * n, 1024) + 1)
        threshold = (low - (16 if high <= 65536 else 24)) // 2
        if high > 2**26:
            threshold = min(threshold, 33554431)
        three.require(upper < threshold, ("gap", low, high, upper, threshold))
        low = high
    three.require(low >= 68_500_000, "upper endpoint")
    print(f"{len(rows)} contiguous wide occupation slabs from bit 8192 through {low:,}")


if __name__ == "__main__":
    main()
