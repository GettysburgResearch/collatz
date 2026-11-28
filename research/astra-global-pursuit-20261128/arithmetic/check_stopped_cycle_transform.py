"""Finite rational checks for native stopped leaves and the marked cycle ladder."""

from fractions import Fraction
from math import exp, log1p


def check(condition):
    if not condition:
        raise RuntimeError("stopped cycle transform control failed")


def shortcut(value):
    return (3 * value + 1) // 2 if value % 2 else value // 2


def leaves(barrier, deadline):
    live = [(0, 0, 0)]
    stopped = {}
    while live:
        length, grade, intercept = live.pop()
        if intercept >= barrier * 3**grade:
            step = 3**grade
            endpoint = (intercept * pow(2**length, -1, step) - 1) % step + 1
            source = (2**length * endpoint - intercept) // step
            remainder = Fraction(intercept - barrier * step, 2**length)
            check(0 <= remainder < Fraction(1, 2))
            check(0 < source <= 2**length - barrier)
            check(Fraction(source + barrier, 2**length)
                  == (endpoint - remainder) / step)
            stopped[(length, source)] = grade, endpoint
        elif length < deadline:
            live.append((length + 1, grade, intercept))
            live.append((length + 1, grade + 1, 3 * intercept + 2**length))
    return stopped


def physical_stop(source, barrier, deadline):
    value = source
    grade = 0
    gain = Fraction(1)
    for time in range(1, deadline + 1):
        grade += value % 2
        gain *= Fraction(3 if value % 2 else 1, 2)
        value = shortcut(value)
        if value / gain - source >= barrier:
            return time, grade, value
    return None


def native_checks():
    comparisons = 0
    marked = 0
    for barrier in (Fraction(1, 4), Fraction(1), Fraction(7, 3),
                    Fraction(9), Fraction(75, 4)):
        deadline = 12
        stopped = leaves(barrier, deadline)
        for source in range(1, 1200):
            physical = physical_stop(source, barrier, deadline)
            found = []
            for length in range(1, deadline + 1):
                residue = (source - 1) % 2**length + 1
                entry = stopped.get((length, residue))
                if entry is not None:
                    grade, endpoint = entry
                    value = endpoint + (source - residue) // 2**length * 3**grade
                    found.append((length, grade, value))
            check(found == ([] if physical is None else [physical]))
            if physical and physical[2] == 2:
                time, grade, _ = physical
                rung = Fraction(2**(time + 1), 3**grade)
                check(Fraction(3, 4) * rung - source < barrier <= rung - source)
                marked += 1
            comparisons += 1
    return comparisons, marked


def integral_checks():
    # Integrate in u=L-h, keeping the verified e^(-lambda u) endpoint in view.
    for source in (1, 3, 12):
        rate = 0.4
        width = 0.005
        limit = 10000
        rung = 10**10
        total = 0.0
        for j in range(limit):
            u = source + (j + 0.5) * width
            total += rate * width * exp(rate * (rung - u) * log1p(-u / rung))
        check(abs(total / exp(-rate * source) - 1) < 1e-6)


if __name__ == "__main__":
    tests, marked = native_checks()
    integral_checks()
    print(f"{tests} ordinary stops, {marked} marked cycle windows, 3 quadrature checks")
