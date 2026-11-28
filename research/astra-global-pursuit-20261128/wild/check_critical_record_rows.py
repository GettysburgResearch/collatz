"""Finite integer controls for the fixed-root and global first-hit row formulas."""

from collections import Counter
from fractions import Fraction


def require(value, detail):
    if not value:
        raise RuntimeError(detail)


def raw_step(value):
    return (3 * value + 1) // 2 if value % 2 else value // 2


def odd_step(value):
    numerator = 3 * value + 1
    gap = (numerator & -numerator).bit_length() - 1
    return numerator >> gap, gap


def first_root_rows(root, max_depth, max_clock):
    rows = Counter()
    residue_rows = Counter()
    for source in range(1, root * (1 << max_clock) + 1, 2):
        state, depth, clock = source, 0, 0
        while depth <= max_depth and clock <= max_clock:
            if state == root:
                rows[depth, clock] += 1
                residue_rows[depth, clock, source % 3] += 1
                break
            state, gap = odd_step(state)
            clock += gap
            depth += 1
    return rows, residue_rows


def anchor_recurrence():
    total = 0
    depths, clocks = 6, 12
    for root in (1, 5, 7, 13):
        rows, residues = first_root_rows(root, depths, clocks)
        for depth in range(1, depths + 1):
            for clock in range(clocks + 1):
                unrestricted = sum(
                    residues[depth - 1, clock - gap, pow(2, -gap, 3)]
                    for gap in range(1, clock + 1)
                )
                reset = int((root, depth, clock) == (1, 1, 2))
                require(rows[depth, clock] == unrestricted - reset,
                        (root, depth, clock, unrestricted, reset))
                total += 1
    return total


def raw_path_to_one(source):
    path = [source]
    while path[-1] != 1:
        require(len(path) < 2500, source)
        path.append(raw_step(path[-1]))
    return path


def raw_split_control():
    cases = 0
    for source in range(1, 1501):
        base = raw_path_to_one(source)
        # One ordinary lap includes both possible relative anchor positions.
        path = base + [2, 1]
        for barrier in map(Fraction, ("5/4", "3/2", "7/4", "2", "3")):
            odd_count = 0
            for date, state in enumerate(path[1:], 1):
                odd_count += path[date - 1] % 2
                gain = Fraction(3 ** odd_count, 2 ** date)
                if gain < barrier:
                    continue
                require(len(set(path[:date + 1])) == date + 1, source)
                require(barrier <= gain < 3 * barrier / 2, source)
                initial_twos = (source & -source).bit_length() - 1
                odd_source = source >> initial_twos
                anchor_clock = len(base) - 1
                anchor_odd = sum(value % 2 for value in base[:-1])
                if anchor_clock >= date:
                    remainder = raw_path_to_one(state)
                    recovered = (date + len(remainder) - 1,
                                 odd_count + sum(x % 2 for x in remainder[:-1]))
                else:
                    # The only positive cycle is 1, 2 among these tested paths.
                    require(state == 2, (source, state))
                    recovered = (date - 1, odd_count - 1)
                require(recovered == (anchor_clock, anchor_odd),
                        (source, state, recovered))
                native, depth, clock = odd_source, 0, 0
                while native != 1:
                    native, gap = odd_step(native)
                    depth += 1
                    clock += gap
                require((depth, clock) == (anchor_odd, anchor_clock - initial_twos),
                        (source, initial_twos, state))
                cases += 1
                break
    return cases


if __name__ == "__main__":
    print(f"{anchor_recurrence()} first-hit rows; "
          f"{raw_split_control()} raw first-up anchor splits")
