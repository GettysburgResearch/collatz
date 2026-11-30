"""An exact convergent critical record whose word is far from all target-one paths."""

import json


def shortcut(n):
    return (3 * n + 1) // 2 if n & 1 else n // 2


def critical_word(length):
    # Keep the raw multiplier in [1, 4] until a terminal run of five ones.
    numerator = denominator = 1
    random_state = 137
    bits = []
    for t in range(length):
        random_state = (1664525 * random_state + 1013904223) & 0xFFFFFFFF
        bit = random_state >> 31
        if numerator < 2 * denominator:
            bit = 1
        elif 3 * numerator > 8 * denominator:
            bit = 0
        if t >= length - 5:
            bit = 1
        bits.append(bit)
        numerator *= 3**bit
        denominator *= 2
        if t < length - 5:
            assert denominator <= numerator <= 4 * denominator
    return bits


def realize(bits):
    multiplier = 1
    intercept = 0
    for index, bit in enumerate(bits):
        multiplier *= 3**bit
        intercept = 3**bit * intercept + (2**index) * bit
    modulus = 2**len(bits)
    return (-intercept * pow(multiplier, -1, modulus)) % modulus or modulus


def exact_distances(pattern, text):
    """Levenshtein distance to each successive text prefix, Myers column update."""
    n = len(pattern)
    mask = 2**n - 1
    top = 1 << (n - 1)
    matches = [sum(1 << i for i, c in enumerate(pattern) if c == bit) for bit in (0, 1)]
    positive, negative, score = mask, 0, n
    output = [score]
    for c in text:
        equal = matches[c]
        xv = equal | negative
        xh = (((equal & positive) + positive) ^ positive) | equal
        ph = negative | ~(xh | positive)
        mh = positive & xh
        score += int(bool(ph & top)) - int(bool(mh & top))
        ph = (ph << 1) | 1
        mh <<= 1
        positive = (mh | ~(xv | ph)) & mask
        negative = ph & xv
        output.append(score)
    return output


def textbook_distances(pattern, text):
    row = list(range(len(pattern) + 1))
    distances = [row[-1]]
    for j, c in enumerate(text, 1):
        after = [j]
        for i, b in enumerate(pattern, 1):
            after.append(min(row[i] + 1, after[-1] + 1, row[i - 1] + (b != c)))
        row = after
        distances.append(row[-1])
    return distances


def check():
    n = 120
    budget = n // 10
    bits = critical_word(n)
    source = realize(bits)
    current = source
    heights = [source]
    for bit in bits:
        assert (current & 1) == bit
        current = shortcut(current)
        heights.append(current)
    assert min(heights[1:]) > source
    assert max(heights[:-1]) < heights[-1] < 32 * source

    clock = n
    while current != 1:
        assert clock < 100_000
        current = shortcut(current)
        clock += 1

    grade = sum(bits)
    limit = (3**budget * 2**n) // (3**grade)
    tested_targets = 0
    smallest_in_box = None
    for candidate in range(1, limit + 1):
        current = candidate
        target_dates = []
        comparisons = []
        for t in range(n + budget + 1):
            if current == 1 and t >= n - budget:
                target_dates.append(t)
            if t != n + budget:
                comparisons.append(current & 1)
                current = shortcut(current)
        if not target_dates:
            continue
        distances = exact_distances(bits, comparisons)
        if candidate <= 30:
            assert distances == textbook_distances(bits, comparisons)
        for t in target_dates:
            d = distances[t]
            assert d > budget
            tested_targets += 1
            smallest_in_box = d if smallest_in_box is None else min(smallest_in_box, d)
    assert smallest_in_box is not None
    return {"word": "".join(map(str, bits)), "source": source, "N": n,
            "grade": grade, "record": heights[-1], "first_hit_1": clock,
            "excluded_budget": budget, "largest_candidate_source": limit,
            "target_one_words_checked": tested_targets, "minimum_in_candidate_box": smallest_in_box}


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Use normal Python so the assertions execute.")
    print(json.dumps(check(), indent=2))
