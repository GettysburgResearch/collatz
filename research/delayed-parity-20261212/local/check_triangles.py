"""Exact samples of black-set decompositions and intersections of nested covers."""

from itertools import product


def check(condition):
    if not condition:
        raise AssertionError("triangle control failed")


def black_rectangle(n, xi, denominator=4096):
    """Reconstruct the lower rectangle from candidate top left corners."""
    modulus = 3 ** n
    check(xi % 3 != 0)
    black = {}
    for ell in range(6 * n + 2):
        residue = xi * pow(2, 1 - ell, modulus) % modulus
        for j in range(1, n // 2 + 1):
            distance = min(residue, modulus - residue)
            if distance * denominator <= modulus:
                black[j, ell] = distance
            residue = 9 * residue % modulus
    target = {point for point in black if point[1] <= 4 * n}
    covered = set()
    anchors = 0
    for (left, top), size in black.items():
        if top > 6 * n or (left - 1, top) in black or (left, top + 1) in black:
            continue
        anchors += 1
        # Size parameter in (2) is log_2(modulus / (size * denominator)).
        column = size * denominator
        for j in range(left, n // 2 + 1):
            current = column
            for ell in range(top, -1, -1):
                if current > modulus:
                    break
                if ell <= 4 * n:
                    check((j, ell) not in covered)
                    covered.add((j, ell))
                current *= 2
            column *= 9
    check(target == covered)
    for j, ell in target:
        small = 3 ** (n + 2 - 2 * j)
        residue = xi * pow(2, 1 - ell, small) % small
        signed = residue if 2 * residue < small else residue - small
        divisor = signed & -signed
        odd = signed // divisor
        b = ell + divisor.bit_length() - 1
        a = next(i for i in range(1, j + 1)
                 if (xi * pow(2, 1 - b, 3 ** (n + 2 - 2 * i)) - odd)
                 % (3 ** (n + 2 - 2 * i)) == 0)
        check((a, b) in black)
        check((a - 1, b) not in black and (a, b + 1) not in black)
    return len(target), anchors


def nested(scales, shifts):
    """Intersect dyadic grids with separated centers and check each product bound."""
    width = 2 << scales[-1]
    # Each jump h -> k constrains x to within 2^h of a center spaced by 2^k.
    constraints = list(zip(scales[:-1], scales[1:], shifts))
    active = set(range(width))
    estimate = width
    for h, k, shift in reversed(constraints):
        modulus = 1 << k
        active = {x for x in active if min((x - shift) % modulus,
                                           (shift - x) % modulus) <= (1 << h)}
        estimate = estimate * 12 >> (k - h)
        check(len(active) <= estimate)
    # Independent left-to-right construction of the actual survivors.
    period = 1 << scales[0]
    residues = list(range(period))
    for h, k, shift in constraints:
        modulus = 1 << k
        current = set()
        for delta in range(-(1 << h), (1 << h) + 1):
            r = (shift + delta) % modulus
            if r % period in residues:
                current.add(r)
        residues = current
        period = modulus
    check(active == {x + c for x in residues for c in (0, period)})
    return len(active)


if __name__ == "__main__":
    counts = []
    for n in (21, 37, 64):
        for height in (n, 2 * n, 3 * n):
            for multiplier in (1, 5, 17, 1 + (1 << (n // 3)) * 9 ** (n // 8)):
                counts.append(black_rectangle(n, multiplier << (height - 1)))
    points = sum(c for c, _ in counts)
    check(points > 0)
    print("Black lattice points", points)
    print("Candidate top left corners", sum(c for _, c in counts))
    trials = [nested((0, 5, 10, 15), shifts)
              for shifts in product((0, 1, 11, 331), repeat=3)]
    check(min(trials) < max(trials))
    print("Nested cover comparisons", len(trials))
