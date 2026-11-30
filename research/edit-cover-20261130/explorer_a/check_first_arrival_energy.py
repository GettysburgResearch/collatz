"""Exact small-depth replay for first-arrival collision energy on positive odd roots."""

from fractions import Fraction


def require(condition, message):
    if not condition:
        raise ValueError(message)


def step(n):
    triple = 3 * n + 1
    exponent = (triple & -triple).bit_length() - 1
    return triple >> exponent, exponent


def density_tables(max_depth):
    """Sum all positive exponents by a full period, including the infinite tail."""
    tables = [[Fraction(1)]]
    for depth in range(1, max_depth + 1):
        modulus = 3**depth
        period = 2 * 3 ** (depth - 1)
        tail = (1 << period) - 1
        previous = tables[-1]
        current = []
        for z in range(modulus):
            r = z
            mass = Fraction(0)
            for e in range(1, period + 1):
                r = 2 * r % modulus
                if r % 3 == 1:
                    mass += (1 << (period - e)) * previous[(r - 1) // 3]
            current.append(3 * mass / tail)
        require(sum(current) == modulus, f"wrong Haar mass at depth {depth}")
        tables.append(current)
    return tables


def first_arrival(z, m, tables):
    full = tables[m][z % (3**m)]
    state, clock = z, 0
    for p in range(1, m + 1):
        state, e = step(state)
        clock += e
        if state == z:
            lap = Fraction(3**p, 2**clock)
            return (full - lap * tables[m - p][z % 3 ** (m - p)]) / z
    return full / z


def direct_arrivals(z, depth, maximum_exponent):
    """Enumerate words with each exponent at most the argument."""
    parents = [(z, 0)]
    for _ in range(depth):
        previous = parents
        parents = []
        for y, clock in previous:
            for e in range(1, maximum_exponent + 1):
                numerator = (1 << e) * y - 1
                if numerator % 3 == 0:
                    x = numerator // 3
                    if x != z:
                        parents.append((x, clock + e))
    return parents


def replay():
    depth = 5
    tables = density_tables(depth)
    finite = []
    strict_source_checks = 0
    source_subsets = 0
    for m in range(1, depth + 1):
        energy = Fraction(0)
        for z in range(1, 2**m + 1, 2):
            column = first_arrival(z, m, tables)
            require(column >= 0, f"negative first-hit mass {(m, z)}")
            energy += column**2
            if m > 4:
                continue
            truncated = Fraction(0)
            for x, expected_clock in direct_arrivals(z, m, 6):
                y, clock = x, 0
                correction = Fraction(1)
                for _ in range(m):
                    require(y != z, f"early return from {x} to {z}")
                    correction *= Fraction(3 * y, 3 * y + 1)
                    y, e = step(y)
                    clock += e
                require((y, clock) == (z, expected_clock), f"bad endpoint {x}")
                weight = Fraction(3**m, z * 2**clock)
                require(weight == correction / x, f"wrong correction {x}")
                strict_source_checks += 1
                truncated += weight
            require(truncated <= column, f"truncated paths exceed full mass {(m, z)}")
            source_subsets += 1
        finite.append(energy / m)
    # This exact fixed-point case catches counting the 1 -> 1 loop as a first arrival.
    require(first_arrival(1, 1, tables) == Fraction(1, 4), "missing lap at 1")
    require(first_arrival(3, 0, tables) == Fraction(1, 3), "depth-zero nonunit")
    require(first_arrival(3, 1, tables) == 0, "positive-depth nonunit")
    extension_checks = 0
    x = 31
    for m in range(1, depth + 1):
        z, correction = x, Fraction(1)
        for k in range(m + 1):
            # The natively extended words may be used when no return fits in m steps.
            require(first_arrival(z, m, tables) == tables[m][z % (3**m)] / z,
                    f"unintended short return at {z}")
            lower = correction * tables[m - k][x % 3 ** (m - k)] / x
            require(first_arrival(z, m, tables) >= lower,
                    f"native extension failed at depth {m}, position {k}")
            correction *= Fraction(3 * z, 3 * z + 1)
            z, _ = step(z)
            extension_checks += 1
    print("Haar-normalized exact tables through odd depth", depth)
    print("Simultaneous native-extension inequalities at source 31:", extension_checks)
    print("Finite first-hit source words replayed:", strict_source_checks)
    print("Truncated positive path sets below full rational weights:", source_subsets)
    for m, value in enumerate(finite, 1):
        print(f"R_{m} decimal={float(value):.12g} fraction={value}")


if __name__ == "__main__":
    replay()
