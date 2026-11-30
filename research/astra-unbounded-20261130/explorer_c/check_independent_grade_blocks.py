"""Verify prescribed independent grades for every signed-offset scale modulo 2048.

The coefficient of digit k in each ordinary integer product below is a count
of ordered pairs with residue sum k, in base 65536. There are too few pairs
at a fixed k to carry into its neighboring digit.
"""

import struct

from check_opposite_grade_sumset import grade


def polynomial(residues):
    return sum(1 << (16 * j) for j in residues)


def main():
    modulus = 2 ** 11
    all_grades = list(range(4, 8))
    targets = {g: [x for x in range(modulus) if grade(x, 11) == g]
               for g in all_grades}
    inputs = {g: polynomial(z) for g, z in targets.items()}
    scales = sorted({pow(3, i, modulus) for i in range(512)})
    if len(scales) != 512 or pow(3, 512, modulus) != 1:
        raise ArithmeticError('power-of-three scale group')
    block_bits = 16 * modulus
    mask = (1 << block_bits) - 1
    minima = {(p, q): modulus for p in all_grades for q in all_grades}
    decoder = struct.Struct('<2048H')
    for scale in scales:
        for q in all_grades:
            scaled = polynomial([(scale * z) % modulus for z in targets[q]])
            for p in all_grades:
                product = inputs[p] * scaled
                wrapped = (product & mask) + (product >> block_bits)
                counts = decoder.unpack(wrapped.to_bytes(2 * modulus, 'little'))
                if sum(counts) != len(targets[p]) * len(targets[q]):
                    raise ArithmeticError((p, q, scale, 'ordered pair total'))
                low = min(counts)
                if low < 8:
                    raise ArithmeticError((p, q, scale, counts.index(low), low))
                minima[p, q] = min(minima[p, q], low)
    print(f'{len(scales)} odd scales, {modulus} sums, 16 ordered grade pairs:')
    print(f'{len(scales)*modulus*16} simultaneous nonempty residue cells.')
    for p in all_grades:
        print(f'grade {p}, minimum with grades 4,5,6,7:',
              *(minima[p, q] for q in all_grades))


if __name__ == '__main__':
    main()
