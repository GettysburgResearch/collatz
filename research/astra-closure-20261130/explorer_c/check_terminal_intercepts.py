"""Exact two-word integer carries and their real-interval extensions, no FFT."""

from itertools import combinations


def check(condition, message):
    if not condition:
        raise ArithmeticError(message)


def pair_carries(duration, grade, cap):
    """Bit i denotes the exact ordinary carry sum i, restricted to 0..cap."""
    mask = (1 << (cap + 1)) - 1
    current = {(0, 0): 1}
    for date in range(duration):
        following = {}
        low = max(0, grade - (duration - date - 1))
        high = min(grade, date + 1)
        for left in range(low, high + 1):
            for right in range(left, high + 1):
                sums = 0
                for a in range(min(left, 1) + 1):
                    for b in range(min(right, 1) + 1):
                        shift = 0
                        if a:
                            shift += 3 ** (grade - left) << date
                        if b:
                            shift += 3 ** (grade - right) << date
                        source = tuple(sorted((left - a, right - b)))
                        if shift <= cap:
                            sums |= (current.get(source, 0) << shift) & mask
                following[left, right] = sums
        current = following
    return current[grade, grade]


def exact_words(duration, grade):
    return {
        sum(3 ** (grade - i - 1) << d for i, d in enumerate(word))
        for word in combinations(range(duration), grade)
    }


def main():
    for r in range(1, 8):
        for k in range(r + 1):
            words = exact_words(r, k)
            sums = {a + b for a in words for b in words}
            check(pair_carries(r, k, max(sums)) == sum(1 << a for a in sums),
                  (r, k, "independent enumeration"))
    q = 2 ** 15
    lo, hi = 19 * q // 32, 3 * q
    base = pair_carries(15, 7, hi)
    check((base >> lo) == (1 << (hi - lo + 1)) - 1, "base interval")
    check(5 * q // 4 - 3 ** 7 * 9 >= lo, "arm intercept margin")
    print(f"Base 15/7 covers every carry sum from {lo} through {hi}.")

    stages = [
        (12, 15, [(14, 8), (9, 5), (15, 9)]),
        (15, 20, [(12, 7), (15, 9), (17, 10), (5, 3)]),
        (20, 27, [(17, 10), (16, 10)]),
        (27, 33, [(17, 10), (16, 10)]),
        (33, 36, [(17, 10), (16, 10)]),
    ]
    cases = {block for _, _, blocks in stages for block in blocks}
    tables = {}
    for r, k in cases:
        cap = 9 << r
        tables[r, k] = pair_carries(r, k, cap).to_bytes((cap + 8) // 8, "little")
    for h4, next4, blocks in stages:
        legal = []
        for r, k in blocks:
            q, p = 2 ** r, 3 ** k
            bits = tables[r, k]
            # h, next have denominator 4. An overlap of at least 1/64.
            lo = max(0, (next4 * q - p * h4 + 3) // 4)
            hi = (16 * h4 - 1) * q // 64
            classes = bytearray(p)
            for d in range(lo, hi + 1):
                if (bits[d // 8] >> (d % 8)) & 1:
                    classes[d % p] = 1
            legal.append((q, p, classes))
        for z in range(3 ** 10):
            if not any(seen[q * z % p] for q, p, seen in legal):
                raise ArithmeticError(("uncovered terminal", h4, z))
        print(f"Covered every terminal mod 59049 from {h4}/4 through {next4}/4.")

    q, p = 2 ** 22, 3 ** 14
    cap = 44 * q // 5
    large = pair_carries(22, 14, cap)
    mask = (1 << p) - 1
    residues = 0
    while large:
        residues |= large & mask
        large >>= p
    check(residues == mask, "reverse expanding block below 8.8")
    print(f"All {p} reverse high residues have a representative at most 8.8 times 2^22.")


if __name__ == "__main__":
    main()
