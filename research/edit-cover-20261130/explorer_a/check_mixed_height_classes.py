"""Replay the physical finite constructions for mixed counted-sibling classes."""

from itertools import combinations, product
import json


def require(condition, description):
    if not condition:
        raise RuntimeError(description)


def forward(source, length):
    word = []
    for _ in range(length):
        bit = source & 1
        word.append(bit)
        source = (3 * source + 1) // 2 if bit else source // 2
    return tuple(word), source


def numerator(word):
    value = 0
    for i, bit in enumerate(word):
        if bit:
            value = 3 * value + 2**i
    return value


def pullback(root, word):
    for bit in reversed(word):
        if bit:
            if root % 3 != 2:
                return None
            root = (2 * root - 1) // 3
        else:
            root *= 2
    return root


def native_grade(source, grade, odd_arrival=False):
    steps = 0
    departures = 0
    while departures < grade or (odd_arrival and source % 2 == 0):
        departures += source % 2
        source = (3 * source + 1) // 2 if source % 2 else source // 2
        steps += 1
    return source, steps


def flexible_checks():
    pairs = 0
    for source in (1, 3, 7, 11, 27, 65):
        for grade in range(1, 4):
            root, native_length = native_grade(source, grade)
            for size in range(4):
                for prefix in product((0, 1), repeat=size):
                    prefix_grade = sum(prefix)
                    if prefix_grade >= grade:
                        continue
                    left = prefix + (1,) * (grade - prefix_grade - 1)
                    for precision in range(3):
                        modulus = 3 ** (grade + precision)
                        period = 2 * modulus // 3
                        margin = len(left) + period
                        total = native_length + margin
                        powers = {pow(2, r, modulus): r for r in range(period)}
                        for residue in range(3**precision):
                            unit = (2**total * root - 3 * numerator(left)
                                    - 3**grade * residue)
                            unit *= pow(2, -len(left), modulus)
                            r = powers[unit % modulus]
                            word = left + (0,) * r + (1,)
                            word += (0,) * (total - len(word))
                            y = pullback(root, word)
                            require(y is not None and y % 3**precision == residue,
                                    "flexible residue mismatch")
                            require(forward(y, total) == (word, root),
                                    "flexible word did not replay")
                            source_word, terminal = forward(2**margin * source, total)
                            require(terminal == root and sum(source_word) == sum(word) == grade,
                                    "flexible reference clock or grade mismatch")
                            gap_num = 2**total * root - 3**grade * y
                            require(gap_num == 3 * numerator(left) + 2**(len(left) + r),
                                    "flexible real gap mismatch")
                            pairs += 1
    return pairs


def centered_core_checks():
    pairs = 0
    nonunits = 0
    tests = 0
    for source in (7, 27, 31, 127, 255):
        for margin in range(2, 6):
            for size in range(3):
                for prefix in product((0, 1), repeat=size):
                    grade = sum(prefix)
                    level = margin - size + 2 * grade
                    if level <= 0:
                        continue
                    for native_k in range(1, 12):
                        root, native_length = native_grade(source, native_k, odd_arrival=True)
                        if 2 * native_k - native_length == level:
                            break
                    else:
                        continue
                    k = native_k - grade
                    if not 1 <= k <= 8:
                        continue
                    tests += 1
                    total = 2 * k + size
                    require(total == native_length + margin, "balanced clock identity")
                    native_word, native_end = forward(2**margin * source, total)
                    require(native_end == root and sum(native_word) == native_k,
                            "balanced reference mismatch")
                    # A positive composition of 2k into k gaps. Reading the
                    # resulting bits backward gives the core inverse path.
                    for starts in combinations(range(1, 2 * k), k - 1):
                        indices = {0, *starts}
                        core = tuple(int(i in indices) for i in range(2 * k))
                        word = prefix + core
                        y = pullback(root, word)
                        if y is None:
                            continue
                        require(forward(y, total) == (word, root) and sum(word) == native_k,
                                "balanced physical replay mismatch")
                        mid = forward(y, size)[1]
                        for p in range(3):
                            modulus = 3 ** (p + grade)
                            prescribed = pow(2, -size, modulus) * (
                                numerator(prefix) + 3**grade * (y % 3**p))
                            require(mid % modulus == prescribed % modulus,
                                    "balanced mixed-digit reconstruction mismatch")
                        pairs += 1
                        nonunits += y % 3 == 0
    require(tests and pairs and nonunits, "finite replay has empty coverage")
    return {"first_crossings": tests, "true_word_pairs": pairs,
            "sources_divisible_by_three": nonunits}


if __name__ == "__main__":
    print(json.dumps({"elementary_pairs": flexible_checks(),
                      "centered_core": centered_core_checks()}, indent=2))
