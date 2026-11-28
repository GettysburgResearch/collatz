"""Exact finite-boundary checks for the positive cube and resonant pulse tiling."""

from fractions import Fraction


def require(ok, context):
    if not ok:
        raise ValueError(context)


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def check_path(start, length):
    half = Fraction(1, 2)
    third = Fraction(1, 3)
    first_weight = Fraction(3, 2 * start + 7)
    n, weight = start, first_weight
    path = []
    pulse_mass = weight * (2 * n + half)
    for date in range(length):
        path.append((n, weight))
        slope = Fraction(3 if n % 2 else 1, 2)
        next_n, next_weight = step(n), weight / slope
        a, b = 2 * n + half, 2 * n + 1
        require(2 * next_n + half == slope * b, (start, date, 'native scaling'))
        require(pulse_mass == weight * a, (start, date, 'left edge'))
        pulse_mass += weight / 2
        require(pulse_mass == next_weight * (2 * next_n + half),
                (start, date, 'right edge'))
        n, weight = next_n, next_weight

    for exponent in (-2, -1, 0, 1, 2, 3):
        moment = sum(w * (x + half) ** exponent for x, w in path)
        signed = sum((1 if x % 2 else -1) * w * (x + half) ** exponent
                     for x, w in path)
        dilation = Fraction(3) ** exponent / 3
        left = (1 - dilation) * signed - (1 + dilation - Fraction(2) ** exponent) * moment
        right = sum(w * (Fraction(2 * x + 1) ** exponent - (2 * x + half) ** exponent)
                    for x, w in path)
        right += first_weight * (2 * start + half) ** exponent
        right -= weight * (2 * n + half) ** exponent
        require(left == right, (start, length, exponent, 'Mellin identity'))

    for radius in (9, 30, 127):
        def cutoff(x):
            return radius ** 2 - max(0, radius - x) ** 2

        left = sum((1 if x % 2 else -1) * w * cutoff(x) for x, w in path)
        right = sum(w * (cutoff(x) - cutoff(2 * x) +
                         (1 + (1 if x % 2 else -1)) * third * cutoff(3 * x + 1))
                    for x, w in path)
        right += first_weight * cutoff(2 * start) - weight * cutoff(2 * n)
        require(left == right, (start, length, radius, 'cutoff identity'))
        for date in range(5):
            a = 3 ** date
            b = (a - 1) // 2
            for x, _ in path:
                h = a * x
                cubic = cutoff(b + 3 * h) - 3 * cutoff(b + 2 * h)
                cubic += 3 * cutoff(b + h) - cutoff(b)
                require(cubic >= 0, (start, date, x, radius, 'third difference'))


def main():
    for denominator in range(2, 38):
        for numerator in range(1, denominator):
            u = Fraction(numerator, denominator)
            require(3 * ((1 - u) - (1 - u ** 2)) + (1 - u ** 3) == (1 - u) ** 3,
                    (numerator, denominator, 'positive cube'))
    count = 0
    for start in range(1, 65):
        for length in (1, 3, 11, 31):
            check_path(start, length)
            count += 1
    print(f'{count} native pulse tilings, {6 * count} Mellin identities, '
          f'{3 * count} physical cutoff identities, and 666 rational cubes checked')


if __name__ == '__main__':
    main()
