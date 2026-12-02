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


def evaluate(center, offsets, windings, expected):
    labels = [center + offset for offset in offsets]
    order = sorted(range(len(labels)), key=labels.__getitem__)
    differences = []
    valuations = Counter()
    for step in range(len(windings) + 1):
        if len(set(labels)) != 8 or sorted(range(8), key=labels.__getitem__) != order:
            raise ArithmeticError("distinct physical rank order failed")
        states, tags = zip(*(physical_state(label) for label in labels))
        if min(states) < MINIMUM or max(states) > 3 * MINIMUM:
            raise ArithmeticError("path left the physical strip")
        differences.append(sum(labels[:4]) - sum(labels[4:]))
        if step == len(windings):
            break
        next_labels = []
        for label, state, tag in zip(labels, states, tags):
            next_label, remainder = divmod(3 * label + tag, 1 << windings[step])
            if remainder:
                raise ArithmeticError("invalid common winding")
            native = 3 * state + 1
            valuation = (native & -native).bit_length() - 1
            if physical_state(next_label)[0] != native >> valuation:
                raise ArithmeticError("native odd successor mismatch")
            valuations[valuation] += 1
            next_labels.append(next_label)
        labels = next_labels
    if tuple(differences) != expected:
        raise ArithmeticError("four-sum differences changed")
    print(len(windings), "edges on eight native paths, valuations", dict(sorted(valuations.items())))
    print("Four-sum differences", differences)


if __name__ == "__main__":
    evaluate(2 * MINIMUM, OFFSETS, WINDINGS, EXPECTED)
    ordered_offsets = (
        -2038914, -527234, 512442, 2183834, -1941823, -295711, 422757, 1944905
    )
    pairs = list(zip(ordered_offsets[:4], ordered_offsets[4:]))
    if any(max(a) >= min(b) for a, b in zip(pairs, pairs[1:])):
        raise ArithmeticError("the four intervals overlap")
    evaluate(
        96076792050570584,
        ordered_offsets,
        (2, 1, 2, 1, 2, 2, 1, 2, 1, 2, 1, 2),
        (0, 1, 2, 2, 4, 3, 2, 3, 2, 4, 3, 4, 3),
    )
