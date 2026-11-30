"""Exact all-intercept verification of the four directed quadratic schedules."""

from collections import Counter
import struct

from check_opposite_grade_sumset import grade

MODULUS = 2048
PERIOD = 172
# direction -1 means the linear arm has the high grade; +1 means the square.
# Indices of exceptions to high=7 use zero-based eleven-block clocks.
SCHEDULES = {
    (-1, 1): (1, {0: 8, 86: 6, 170: 6, 171: 6}),
    (-1, 5): (0, {2: 6, 8: 6}),
    (1, 1): (1, {42: 6, 128: 6, 170: 8, 171: 6}),
    (1, 5): (0, {56: 6, 164: 6}),
}


def coefficients(residues):
    # The even derivative can map two different inputs onto one residue.
    return sum(value << (16 * index) for index, value in Counter(residues).items())


def main():
    groups = {p: [x for x in range(MODULUS) if grade(x, 11) == p]
              for p in range(5, 9)}
    polynomials = {p: coefficients(values) for p, values in groups.items()}
    mask = (1 << (16 * MODULUS)) - 1
    decoder = struct.Struct('<2048H')

    def counts(p, q, c):
        left = coefficients((-c * u) % MODULUS for u in groups[p])
        prod = left * polynomials[q]
        wrapped = (prod & mask) + (prod >> (16 * MODULUS))
        values = decoder.unpack(wrapped.to_bytes(2 * MODULUS, 'little'))
        if sum(values) != len(groups[p]) * len(groups[q]):
            raise ArithmeticError('ordered pair count')
        return values

    if counts(7, 5, 2)[0] or counts(5, 7, 2)[0]:
        raise ArithmeticError('the Y=2X degeneracy should forbid both grade gaps')
    for (direction, coset), (start, changes) in SCHEDULES.items():
        level = start
        minimum = MODULUS
        for index in range(PERIOD):
            low = 5 + index % 2
            high = changes.get(index, 7)
            p, q = (high, low) if direction == -1 else (low, high)
            slope = 2 * coset * pow(3, level % 256, 1024) % MODULUS
            minimum = min(minimum, min(counts(p, q, slope)))
            level += q - p
        if minimum < 5 or level != start + direction * 256:
            raise ArithmeticError((direction, coset, level, minimum))
        print(f'direction {direction:+}, coset {coset}, initial exponent {start}, '
              f'net exponent {level-start:+}, minimum splits {minimum}.')
    if not 3 ** 1202 > 2 ** 1892:
        raise ArithmeticError('high schedule fails to expand')
    for x in range(1, 19):
        y = x
        for _ in range(250):
            if y == 1:
                break
            y = (3 * y + 1) // 2 if y % 2 else y // 2
        if y != 1:
            raise ArithmeticError(('positive bounded tail', x))
    print('1,409,024 exact intercept tests; high multiplier >1, '
          'all positive sites through 18 reach 1.')


if __name__ == '__main__':
    main()
