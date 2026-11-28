"""Finite actual-path checks of block padding, matching clocks, and the loss identity."""

from fractions import Fraction


def require(condition, message):
    if not condition:
        raise ValueError(message)


def inverse(z, e):
    value, remainder = divmod((1 << e) * z - 1, 3)
    if remainder or value % 3 == 0:
        return None
    return value


def padded_path(z, blocks, width, slope):
    current, spent, intercept = z, 0, Fraction(0)
    outward = []
    for block in range(1, blocks + 1):
        for position in range(1, width + 1):
            if position < width:
                candidates = range(1, 5)
            else:
                stop = slope * width * block
                candidates = range(stop - spent, stop - spent + 4)
            e, child = next(
                (e, child) for e in candidates if (child := inverse(current, e)) is not None
            )
            spent += e
            outward.append(e)
            intercept += Fraction(3 ** (len(outward) - 1), 1 << spent)
            current = child
        require(stop <= spent <= stop + 3, "padded block clock")
    require(current == Fraction(1 << spent, 3 ** len(outward)) * (z - intercept), "affine inverse")
    return current, spent, intercept, outward


def finite_orbit(gaps, lift):
    total, intercept = 0, 0
    for e in gaps:
        intercept = 3 * intercept + (1 << total)
        total += e
    grade = len(gaps)
    period = 1 << (total + 1)
    residue = ((1 << total) - intercept) * pow(3 ** grade, -1, period) % period
    start = residue + lift * period
    endpoint = start
    for e in gaps:
        value = 3 * endpoint + 1
        require(value & -value == 1 << e, "native exact gap")
        endpoint = value >> e
    return start, endpoint


def run():
    checked = 0
    for blocks in (1, 2, 3):
        width, slope = 8, 5
        degree = blocks * width
        for modulus in (4, 5, 7):
            for phase in range(modulus):
                gaps = [1 + ((i + phase) % modulus == 0) for i in range(degree)]
                native_clock = sum(gaps)
                for lift in (0, 1):
                    start, end = finite_orbit(gaps, lift)
                    odd, cost, beta, outward = padded_path(end, blocks, width, slope)
                    for extra in (0, 3):
                        j = slope * degree + 3 - native_clock + extra
                        lift_clock = j + native_clock - cost
                        require(lift_clock >= 0, "nonnegative ordinary even lift")
                        candidate = odd << lift_clock
                        v = candidate >> lift_clock
                        for e in reversed(outward):
                            value = 3 * v + 1
                            require(value & -value == 1 << e, "alternative exact gap")
                            v = value >> e
                        require(v == end and cost + lift_clock == j + native_clock, "balanced witness")
                        for end_loss in (Fraction(1), Fraction(3, 2), Fraction(2)):
                            height = Fraction(1 << native_clock, 3 ** degree) * (end + end_loss)
                            predicted = Fraction(1 << (j + native_clock), 3 ** degree) * (end_loss + beta)
                            require((1 << j) * height - candidate == predicted, "absolute loss")
                            require((1 << j) * height > (start << j), "positive native correction")
                        checked += 1
    print(f"{checked} ordinary balanced witnesses matched two clocks and three finite terminal losses")


if __name__ == "__main__":
    run()
