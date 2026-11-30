"""Replay the positive-product and shifted-grid congruences with exact integers."""
from fractions import Fraction
from itertools import combinations_with_replacement, product
import json


def require(condition):
    if not condition:
        raise AssertionError("product grade arithmetic check failed")


def orbit_prefix(start, horizon):
    state = start
    odd_dates = []
    correction = Fraction()
    for date in range(horizon):
        if state % 2:
            odd_dates.append(date)
            correction += Fraction(2**date, 3**len(odd_dates))
            state = (3 * state + 1) // 2
        else:
            state //= 2
    require(start + correction == Fraction(2**horizon * state, 3**len(odd_dates)))
    return odd_dates, correction


def multiple_of_two_power(value, depth):
    return value.denominator % 2 and value.numerator % 2**depth == 0


def product_test(x, y, horizon):
    paths = [orbit_prefix(value, horizon) for value in (x, y, x * y)]
    (a, f), (b, g), (c, k) = paths
    depth = max(len(c), len(a) + len(b))
    terms = [(date, 3 ** (depth - j)) for j, date in enumerate(c, 1)]
    terms.extend(
        (s + t, 3 ** (depth - i - j))
        for i, s in enumerate(a, 1)
        for j, t in enumerate(b, 1)
    )
    number = sum(coefficient << offset for offset, coefficient in terms)
    require(number == 3**depth * (k + f * g))
    require(number > 0 and number % 2**horizon == 0)
    previous = -1
    for stop in sorted({offset for offset, _ in terms if offset < horizon} | {horizon}):
        if previous >= 0:
            low = sum(coefficient << offset for offset, coefficient in terms if offset < stop)
            require(2**stop <= low <= (len(terms) * 3**depth) << previous)
            require(low % 2**stop == 0)
        previous = stop


def grid_test(n, shifts, horizon):
    cells = list(combinations_with_replacement(shifts, 2))
    corrections = {}
    counts = {}
    for i, j in cells:
        dates, value = orbit_prefix((n+i)*(n+j), horizon)
        corrections[i, j] = value
        counts[i, j] = len(dates)
    i, j = shifts[0], shifts[-1]
    a, b = corrections[i, i], corrections[j, j]
    h = j - i
    quadratic = (a-b-h*h)**2 + 4*h*h*a
    require(quadratic == (a-b)**2 + 2*h*h*(a+b) + h**4)
    require(quadratic > 0 and multiple_of_two_power(quadratic, horizon))
    for u, v in cells:
        left = (2*j-2*i)*(corrections[u, v] + u*v)
        right = (2*j-u-v)*(a+i*i) + (u+v-2*i)*(b+j*j)
        require(multiple_of_two_power(left-right, horizon))
    return sum(counts.values())


def main():
    product_cases = 0
    grid_cases = 0
    for x, y in product(range(-15, 18, 2), repeat=2):
        for horizon in (1, 2, 5, 11, 21):
            product_test(x, y, horizon)
            product_cases += 1
    minima = {}
    for shifts in ((0, 2), (-4, 0, 8), (0, 2, 4, 6), (0, 6, 18, 24)):
        for horizon in (1, 3, 8, 17, 36, 71):
            minimum = None
            for n in range(1, 76, 2):
                count = grid_test(n, shifts, horizon)
                minimum = count if minimum is None else min(minimum, count)
                grid_cases += 1
            minima[f"{shifts} / {horizon}"] = minimum
    print(json.dumps({"product_cases": product_cases, "shifted_grid_cases": grid_cases,
                      "sample_minimum_total_grid_counts": minima}, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
