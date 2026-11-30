"""Exact finite layer controls for the ternary pole decomposition.

Use p=2, tau=1 only for these finite rational coefficient identities. They
do not invoke the infinite strict-contraction parameter hypothesis.
"""

import json
from collections import Counter


def require(truth):
    if not truth:
        raise ArithmeticError("ternary pole identity failed")


def v3(number):
    require(number != 0)
    count = 0
    while number % 3 == 0:
        number //= 3
        count += 1
    return count


def center_layers(b, depth):
    # Store the (possibly unreduced) numerator over the common 2^t.
    layers = [[(-b, 0)]]
    for t in range(depth):
        next_layer = []
        for numerator, grade in layers[-1]:
            next_layer.append((numerator, grade))
            next_layer.append((3 * numerator + (1 << t), grade + 1))
        layers.append(next_layer)
    return layers


def legal_layers(n, depth):
    layers = [[(n, 0)]]
    for _ in range(depth):
        new = []
        for y, grade in layers[-1]:
            new.append((2 * y, grade))
            if y % 3 == 2:
                new.append(((2 * y - 1) // 3, grade + 1))
        layers.append(new)
    return layers


def main():
    depth = 9
    records = Counter()
    for b in (1, 2, 5, 17, 39):
        centers = center_layers(b, depth)
        for n in range(1, 75):
            legal = legal_layers(n, depth)
            for t in range(depth + 1):
                whole = sum(
                    3 ** (grade + v3((n << t) - numerator))
                    for numerator, grade in centers[t]
                )
                deep = sum(9**grade * 3 ** v3(y + b) for y, grade in legal[t])
                shallow = sum(
                    3 * 9**grade * 4 ** (t - k - 1)
                    for k in range(t)
                    for y, grade in legal[k]
                    if y % 3 != 2
                )
                require(whole == deep + shallow)
                records["formal_word_evaluations"] += len(centers[t])
                records["exact_layer_equalities"] += 1

    # The coefficient of 3^j in the radial identity at sufficiently fine depth
    # is exactly the fixed ordinary source contribution in each finite layer.
    for s in (1, 3, 7, 27, 33):
        for n in range(1, 50):
            legal = legal_layers(n, depth)
            center_a = center_layers(3**18 - s, depth)
            center_b = center_layers(3**19 - s, depth)
            for t in range(depth + 1):
                def layer(row):
                    return sum(
                        3 ** (grade + v3((n << t) - numerator))
                        for numerator, grade in row
                    )
                expected = sum(9**grade for y, grade in legal[t] if y == s)
                require(layer(center_b[t]) - layer(center_a[t]) == 2 * 3**18 * expected)
                records["radial_source_coefficients"] += 1
                if expected:
                    records["positive_source_coefficients"] += 1
    print(json.dumps(dict(sorted(records.items())), indent=2))


if __name__ == "__main__":
    main()
