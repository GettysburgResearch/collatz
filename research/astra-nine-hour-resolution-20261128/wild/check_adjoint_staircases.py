"""Replay the finite digit-sum identity and independently enumerate fixed strands."""

from collections import Counter
from itertools import product


def residue_counts(weights, radices, determinant):
    counts = Counter({0: 1})
    for weight, radix in zip(weights, radices):
        new_counts = Counter()
        for start, count in counts.items():
            for digit in range(radix):
                new_counts[(start + digit * weight) % determinant] += count
        counts = new_counts
    return counts


def cyclic_weights(labels, determinant):
    current = 1 % determinant
    weights = []
    for label in labels:
        current = current * 2 * pow(label, -1, determinant) % determinant
        weights.append(current)
    assert current == 1 % determinant
    return weights


def check(labels):
    length = len(labels)
    denominator = 1 << length
    determinant = denominator - 3 ** labels.count(3)
    if determinant <= 0:
        return False
    weights = cyclic_weights(labels, determinant)
    binary = residue_counts(weights, [2] * length, determinant)
    ternary = residue_counts(weights, labels, determinant)
    assert all(binary[r] == 1 + ternary[r] for r in range(determinant))

    numerator = 0
    power = 1
    for label in labels:
        numerator = label * numerator + power
        power *= 2

    def forward(start):
        x = start
        for label in labels:
            x = (label * x + 1) // 2
        return x

    def adjoint(start):
        x = start
        for label in reversed(labels):
            x = 2 * x // label
        return x

    # Positivity of the inverse of L gives 0 <= x <= L^{-1}1
    # on every binary zero-fiber strand.
    ceiling = numerator // determinant
    points = [x for x in range(ceiling + 1) if forward(x) == x]
    cuts = [x for x in range(ceiling + 1) if adjoint(x) == x]
    assert len(points) == binary[0] == len(cuts) + 1
    assert all(left <= cut < right for left, cut, right in zip(points, cuts, points[1:]))
    assert (sum(weights) % determinant == 0) == (numerator % determinant == 0)
    if numerator % determinant == 0:
        assert ceiling % 2 == 1
        assert forward((ceiling - 1) // 2) == (ceiling - 1) // 2
        for x in range(-3, ceiling + 4):
            assert forward(ceiling - x) == ceiling - forward(x)
    return True


if __name__ == "__main__":
    tested = sum(
        check(labels)
        for length in range(1, 10)
        for labels in product((1, 3), repeat=length)
    )
    print(f"Whole-residue counts and fixed-point interlacing verified for {tested} words.")
