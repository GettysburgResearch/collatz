"""Exact finite controls for common-clock congruence steering."""

from collections import Counter
from functools import lru_cache
from math import gcd
import json


def require(condition, message):
    if not condition:
        raise ValueError(message)


def order_two(modulus):
    value = 2 % modulus
    order = 1
    while value != 1:
        value = (2 * value) % modulus
        order += 1
    return order


def valuation_three(n):
    exponent = 0
    while n % 3 == 0:
        n //= 3
        exponent += 1
    return exponent


@lru_cache(maxsize=None)
def tile_dictionary(modulus):
    inv9 = pow(9, -1, modulus)
    frontier = {0: ()}
    while len(frontier) < modulus:
        next_frontier = {}
        for state, word in frontier.items():
            for pair, offset in (((1, 2), 7), ((2, 1), 5)):
                endpoint = (8 * state - offset) * inv9 % modulus
                next_frontier.setdefault(endpoint, word + pair)
        frontier = next_frontier
    return frontier


def genuine_prefix(root, length):
    result = []
    node = root
    for _ in range(length):
        for gap in range(1, 5):
            child, remainder = divmod((node << gap) - 1, 3)
            if remainder == 0 and child % 3:
                result.append(gap)
                node = child
                break
        else:
            raise ValueError("missing unit child")
    return result


def make_word(root, modulus, target, trit):
    order = order_two(modulus)
    scale = 6 * order
    precision = 2 + valuation_three(order)
    prefix = genuine_prefix(root, precision)
    prefix.append(4 * precision + 1 - sum(prefix))
    prefix_state = root % modulus
    for gap in prefix:
        prefix_state = ((prefix_state << gap) - 1) * pow(3, -1, modulus) % modulus
    words = tile_dictionary(modulus)
    tile_count = len(words[0]) // 2
    translate = prefix_state * pow(8 * pow(9, -1, modulus), tile_count, modulus)
    nominal = prefix + list(words[(target - translate) % modulus])
    length = len(nominal)
    raw = sum(nominal) + 2 * scale * length
    conductor = 3 ** (length + 1)
    bases = []
    total = 0
    for index, gap in enumerate(nominal):
        total += gap + 2 * scale
        term = pow(3, index, conductor) * pow(2, raw - total, conductor)
        bases.append(term % conductor)
    numerator = (pow(2, raw, conductor) * root - sum(bases)) % conductor
    wanted = trit * 3 ** length
    require((numerator - wanted) % 3 ** precision == 0, "bad prefix")
    corrections = [0] * (length + 1)
    for index in range(length - precision + 1):
        match = []
        precision_here = 3 ** (precision + index + 1)
        for digit in range(3):
            changed = numerator + bases[index] * (1 - pow(2, -digit * scale, conductor))
            if (changed - wanted) % precision_here == 0:
                match.append((digit, changed % conductor))
        require(len(match) == 1, "trit lift was not unique")
        corrections[index + 1], numerator = match[0]
    require(numerator == wanted, "wrong final numerator")
    result = [
        gap + 2 * scale + scale * (corrections[i + 1] - corrections[i])
        for i, gap in enumerate(nominal)
    ]
    require(all(gap > 0 for gap in result) and sum(result) == raw, "gap budget")
    return result, scale


def replay(root, modulus, target, trit, word, scale, literal):
    endpoint = root
    for gap in word:
        endpoint, residue = divmod((endpoint << gap) - 1, 3)
        require(residue == 0 and endpoint > 0 and endpoint % 2 == 1, "inverse step")
    require((endpoint % modulus, endpoint % 3) == (target, trit), "incoming residue")
    node = endpoint
    for gap in reversed(word):
        numerator = 3 * node + 1
        require(numerator & -numerator == 1 << gap, "wrong forward valuation")
        node = numerator >> gap
    require(node == root, "wrong forward root")
    if literal:
        node = endpoint
        for _ in range(sum(word)):
            node = (3 * node + 1) // 2 if node % 2 else node // 2
        require(node == root, "wrong literal shortcut replay")
    mass = (1 << sum(word)) * root - 3 ** len(word) * endpoint
    require(0 < mass and ((1 << (2 * scale + 1)) - 3) * mass <= 1 << sum(word),
            "height window")
    return endpoint.bit_length()


def main():
    roots = [1, 5, 7, 31, 53, 121, 65537]
    moduli = [m for m in range(5, 82) if gcd(m, 6) == 1]
    rows = []
    histogram = Counter()
    for modulus in moduli:
        clocks = set()
        maximum_bits = 0
        for root in roots:
            for target in range(modulus):
                for trit in range(3):
                    word, scale = make_word(root, modulus, target, trit)
                    clocks.add((len(word), sum(word)))
                    literal = root == 1 and target == 0
                    maximum_bits = max(maximum_bits,
                                       replay(root, modulus, target, trit, word, scale, literal))
                    histogram["physical_routes"] += 1
                    histogram["odd_steps_forward_replayed"] += len(word)
                    if literal:
                        histogram["literal_shortcut_steps"] += sum(word)
        require(len(clocks) == 1, "clock changed across root or residue")
        odd_clock, raw_clock = clocks.pop()
        rows.append([modulus, order_two(modulus), odd_clock, raw_clock, maximum_bits])
    print(json.dumps({"root_values": roots, "rows_m_order_odd_raw_maxbits": rows,
                      "counts": dict(histogram)}, indent=2))


if __name__ == "__main__":
    main()
