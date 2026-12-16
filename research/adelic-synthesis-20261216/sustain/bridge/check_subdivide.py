"""Bounded exact controls for SUBDIVIDE §§4–5. No floor or asymptotic claim."""

from fractions import Fraction
from random import Random


def require(condition, label):
    if not condition:
        raise AssertionError(label)


def affine(word, initial):
    z = Fraction(initial)
    for bit in word:
        z = (3**bit * z + bit) / 2
    return z


def determinant(rows):
    matrix = [row[:] for row in rows]
    result = Fraction(1)
    for i in range(len(matrix)):
        pivot = next((k for k in range(i, len(matrix)) if matrix[k][i]), None)
        if pivot is None:
            return Fraction(0)
        if pivot != i:
            matrix[pivot], matrix[i] = matrix[i], matrix[pivot]
            result = -result
        entry = matrix[i][i]
        result *= entry
        for j in range(i + 1, len(matrix)):
            ratio = matrix[j][i] / entry
            for k in range(i, len(matrix)):
                matrix[j][k] -= ratio * matrix[i][k]
    return result


def examples():
    rng = Random(244)
    for _ in range(160):
        period = rng.randrange(1, 10)
        word = [rng.randrange(2) for _ in range(period)]
        spacing = rng.randrange(45, 100)
        divisor = rng.randrange(2, 5)
        width = spacing // divisor
        horizon = spacing * rng.randrange(2, 5)
        first = rng.randrange(horizon // 3)
        start = first % width
        slots = (horizon - start) // width
        short = (horizon * divisor + spacing - 1) // spacing
        if short >= width or slots < 4:
            continue
        template = (word * (horizon // period + 1))[:horizon]
        actual = template[:]
        for i in range(first, horizon, spacing):
            actual[i] ^= 1
        yield word, template, actual, start, width, short, slots


def check():
    transitions = squares = nonzero = 0
    for word, template, actual, start, width, short, slots in examples():
        period = len(word)
        density = Fraction(sum(word), period)
        reference = [affine(word, 0) / (1 - Fraction(3**sum(word), 2**period))]

        # Choose an ordinary positive representative of the prescribed word.
        modulus = 2 ** len(actual)
        intercept = affine(actual, 0) * modulus
        require(intercept.denominator == 1, "intercept integrality")
        inverse = pow(3**sum(actual), -1, modulus)
        states = [(-intercept.numerator * inverse) % modulus + modulus]
        for u, v in zip(actual, template):
            require(states[-1] % 2 == u, "prescribed parity")
            states.append((3**u * states[-1] + u) // 2)
            reference.append((3**v * reference[-1] + v) / 2)
            require(reference[0].denominator % reference[-1].denominator == 0,
                    "common reference denominator")

        a = int(density * width)
        A, B = 3**a, 2**width
        z, gamma = [], [None]
        for j in range(slots + 1):
            t = start + j * width
            c = Fraction(3) ** (a * j - sum(actual[start:t]))
            y = states[t] - reference[t]
            z.append(c * y / A)
            require(z[-1].denominator % 2, "binary integrality")
            if j < slots:
                require(template[t + short:t + width] == actual[t + short:t + width],
                        "slot tail has a discrepancy")
                q = sum(actual[t:t + short])
                correction = 2**short * (states[t + short] - reference[t + short]) - 3**q * y
                gamma.append(c * correction / 3**q)
            if j:
                require(B * z[j] == A * z[j - 1] + gamma[j], "slot transition")
                transitions += 1

        size = min(3, slots // 2)
        columns = list(range(size)) + [slots - size]
        original = [[z[i + j] for j in columns] for i in range(size + 1)]
        augmented = [original[0]] + [
            [gamma[i + j] for j in columns] for i in range(1, size + 1)
        ]
        value = determinant(augmented)
        require(value == B**size * determinant(original), "determinant scaling")
        if value:
            require(value.numerator % (B**size) == 0, "binary divisibility")
            nonzero += 1
        squares += 1
    require(nonzero > 0, "all determinants vanished")
    return transitions, squares, nonzero


if __name__ == "__main__":
    print("slot transitions, augmented determinants, nonzero determinants", check())
