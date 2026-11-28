"""Finite signed-source and stopping controls in exact arithmetic."""

from fractions import Fraction


def require(condition, message):
    if not condition:
        raise ValueError(message)


def representative(shift, residue, step):
    return residue + (1 + (shift - residue) // step) * step


def check_barrier(height, depth):
    negative_mass = Fraction(0)
    crossing_count = 0
    odd_count = 0
    for residue in range(2**depth):
        value = residue
        negative = Fraction(-height)
        real = Fraction(0)
        slope = Fraction(1)
        odd = 0
        crossed = False
        for time in range(1, depth + 1):
            bit = value % 2
            odd += bit
            factor = 3**bit
            value = (factor * value + bit) // 2
            negative = (factor * negative + bit) / 2
            real = (factor * real + bit) / 2
            slope *= Fraction(factor, 2)
            if negative < 0:
                continue
            crossed = True
            require(negative < Fraction(1, 2), "crossing overshoot")
            initial = representative(-height, residue, 2**time)
            require(initial > 0, "negative source at crossing")
            endpoint = slope * initial + real
            require(endpoint.denominator == 1 and 1 <= endpoint <= 3**odd, "raw period")
            require(3**odd / endpoint <= Fraction(2**time, initial + height), "raw upper")
            crossing_count += 1
            if residue % 2:
                # At the next odd arrival the complete source word uses one more bit.
                while value % 2 == 0 and time < depth:
                    value //= 2
                    real /= 2
                    slope /= 2
                    negative /= 2
                    time += 1
                if time < depth:
                    source = representative(-height, residue, 2 ** (time + 1))
                    final = slope * source + real
                    require(final.denominator == 1 and int(final) % 2 == 1, "odd endpoint")
                    require(1 <= final <= 2 * 3**odd - 1, "odd period")
                    require(3**odd / final <= Fraction(2**time, source + height), "odd upper")
                    odd_count += 1
            break
        candidate = representative(-height, residue, 2**depth)
        if candidate <= 0:
            require(not crossed, "trapped negative source")
            negative_mass += Fraction(1, candidate + height)
    require(negative_mass == sum(Fraction(1, j) for j in range(1, height + 1)), "negative mass")
    return crossing_count, odd_count


def check_odd_threshold(height, level, max_depth):
    stops = 0
    for residue in range(1, 2**max_depth, 2):
        value = residue
        real = Fraction(0)
        negative = Fraction(-height)
        slope = Fraction(1)
        odds = 0
        for time in range(1, max_depth):
            bit = value % 2
            odds += bit
            factor = 3**bit
            value = (factor * value + bit) // 2
            real = (factor * real + bit) / 2
            negative = (factor * negative + bit) / 2
            slope *= Fraction(factor, 2)
            if value % 2 == 0 or negative < level:
                continue
            source = representative(-height, residue, 2 ** (time + 1))
            require(source == representative(0, residue, 2 ** (time + 1)), "source shifts")
            endpoint = slope * source + real
            require(endpoint > level and endpoint < 2 * 3**odds, "least positive odd endpoint")
            require(endpoint.denominator == 1 and int(endpoint) % 2 == 1, "odd integrality")
            require(negative <= Fraction(3 * level + 1, 2), "level overshoot")
            gap = 3**odds / (endpoint - real)
            require(gap == Fraction(2**time, source), "intrinsic source gap")
            shifted = Fraction(2**time, source + height)
            require(
                shifted - 3**odds / endpoint == shifted * negative / endpoint,
                "overshoot correction",
            )
            stops += 1
            break
    return stops


if __name__ == "__main__":
    totals = [check_barrier(height, 10) for height in [1, 2, 3, 5, 8, 13, 20, 37]]
    higher = sum(
        check_odd_threshold(height, level, 11)
        for height in [1, 3, 8]
        for level in [1, 2, 3, 5]
    )
    print(f"{sum(x for x, _ in totals)} raw crossings, {sum(y for _, y in totals)} odd completions")
    print(f"{higher} positive-level odd stops")
