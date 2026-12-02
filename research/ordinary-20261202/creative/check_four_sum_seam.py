"""Replay the native odd paths in the width-three four-sum control."""

from collections import Counter

MINIMUM = 36028797018963969
OFFSETS = (-606447, -501847, 1937399, 1260343, 325620, 722612, 68788, 972428)
WINDINGS = (1, 2, 1, 2, 2, 1, 2, 1, 2, 1, 2, 2, 1)
EXPECTED = (0, -2, -2, -4, -3, -2, -3, -2, -4, -3, -4, -3, -2, -4)


def physical_state(label):
    if label % 2:
        return label, 1
    if label % 4 == 2:
        return label // 2, 2
    raise ArithmeticError("label has no admissible tag")


def evaluate():
    labels = [2 * MINIMUM + offset for offset in OFFSETS]
    order = sorted(range(len(labels)), key=labels.__getitem__)
    differences = []
    valuations = Counter()
    for step in range(len(WINDINGS) + 1):
        if len(set(labels)) != 8 or sorted(range(8), key=labels.__getitem__) != order:
            raise ArithmeticError("distinct physical rank order failed")
        states, tags = zip(*(physical_state(label) for label in labels))
        if min(states) < MINIMUM or max(states) > 3 * MINIMUM:
            raise ArithmeticError("path left the physical strip")
        differences.append(sum(labels[:4]) - sum(labels[4:]))
        if step == len(WINDINGS):
            break
        next_labels = []
        for label, state, tag in zip(labels, states, tags):
            next_label, remainder = divmod(3 * label + tag, 1 << WINDINGS[step])
            if remainder:
                raise ArithmeticError("invalid common winding")
            native = 3 * state + 1
            valuation = (native & -native).bit_length() - 1
            if physical_state(next_label)[0] != native >> valuation:
                raise ArithmeticError("native odd successor mismatch")
            valuations[valuation] += 1
            next_labels.append(next_label)
        labels = next_labels
    if tuple(differences) != EXPECTED:
        raise ArithmeticError("four-sum differences changed")
    print("13 edges on eight native paths; valuations", dict(sorted(valuations.items())))
    print("Four-sum differences", differences)


if __name__ == "__main__":
    evaluate()
